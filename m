From: "skiinganchor" <skiinganchor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aurral: discuss declarative plugin configuration and activation
Date: Mon, 14 Dec 2026 13:27:42 +0000
Message-ID: <602320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602320
X-GitHub-Login: skiinganchor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214132742.0SiCqLaLC-exZUMdKrkYCnGEXv6BMvrGCnMeoBcl2n0@z>

## Is your feature request related to a problem?

The NixOS Aurral module currently supports declarative installation of plugins through `services.aurral.plugins`, with packages provided by `pkgs.aurralPlugins`.

This works well for reproducible plugin installation and version management. However, **plugin activation and configuration remain imperative operations performed through Aurral's web interface**.

For example:

```nix
services.aurral.plugins = with pkgs.aurralPlugins; [
  lidarr
  metadata
  organizer
];
```

This guarantees that the three plugins are installed, but not that they are enabled or configured as intended.

Plugin configuration is stored in Aurral's persistent application state, outside NixOS configuration management.

Consequently, rebuilding a host from its NixOS configuration does not fully reproduce the plugin setup. Settings also cannot easily be reviewed, version-controlled, or rolled back alongside the corresponding plugin versions.

## Proposed enhancement

I would like to discuss whether it makes sense to extend the Aurral NixOS module to support declarative plugin activation and configuration.

One possible interface could be:

```nix
# Illustrative API, not an existing NixOS option.
services.aurral.pluginSettings = {
  lidarr = {
    enable = true;
    settings = {
      url = "http://127.0.0.1:8686";
      # API key provided separately through a secure mechanism.
    };
  };

  metadata = {
    enable = true;
    settings = {
      # Plugin-specific settings.
    };
  };

  organizer = {
    enable = true;
    settings = {
      # Destination, naming templates, dry-run, etc.
    };
  };
};
```

The exact option structure and setting names would need to follow the actual plugin configuration schemas.

I am not proposing that nixpkgs implement individual plugin-specific configuration options or maintain separate schemas for every upstream plugin.

Ideally, the module would provide a generic mechanism capable of working with any packaged Aurral plugin.

## Questions for maintainers

Before attempting an implementation, I would appreciate feedback on several design questions.

### 1. Should this functionality live in nixpkgs?

Is declarative plugin configuration within the intended scope of the NixOS Aurral module, or should it first be implemented upstream as a supported configuration interface?

An upstream mechanism for applying plugin configuration from a file, environment variables, or a documented API would presumably be preferable to relying on private application internals.

### 2. How should configuration be applied?

Potential approaches include:

- An upstream-supported plugin configuration file loaded during startup.
- An authenticated configuration API with a NixOS-managed, idempotent initialization service.
- A dedicated CLI command for importing or reconciling plugin configuration.

Direct modification of Aurral's SQLite database seems undesirable because of migration compatibility, concurrency, and the risk of corrupting persistent state.

**I would prefer not to introduce database manipulation into the NixOS module.**

### 3. How should secrets be handled?

Plugins such as Lidarr require API credentials.

Any implementation should avoid storing secrets in the world-readable Nix store. Ideally, it should integrate with existing NixOS facilities such as systemd credentials or protected environment files.

Non-sensitive settings could remain directly in Nix expressions.

### 4. What should happen when UI and declarative settings differ?

We should define whether declarative settings:

- Take precedence over UI changes.
- Are applied only during initial installation.
- Are reconciled on service startup.
- Can coexist with settings managed through the UI.

A clear ownership model would help avoid unexpected configuration changes or data loss.

### 5. How should plugin upgrades and removals behave?

Since `pkgs.aurralPlugins` already supports reproducible plugin versions, the implementation should consider:

- Configuration schema changes between plugin releases.
- Removed or renamed settings.
- Plugins disabled or removed from the NixOS configuration.
- Preserving existing settings when declarative management is not enabled.
- Idempotency and appropriate service restart behavior.

## Expected behavior

Ideally, a NixOS administrator could:

1. Declare the desired plugins and their configuration.
2. Keep non-sensitive settings under version control.
3. Supply credentials securely.
4. Rebuild or recreate a machine and obtain an equivalent plugin configuration.
5. Upgrade or roll back plugin versions and settings together.
6. Continue using the current UI-managed workflow when declarative configuration is not requested.

The current behavior should remain the default for backward compatibility.

## Additional context

Relevant implementation files:

- [[Aurral NixOS module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/aurral.nix)](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/aurral.nix)
- [[Aurral plugin packaging](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/au/aurral/plugins.nix)](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/au/aurral/plugins.nix)
- [[Upstream plugin repository](https://github.com/lklynet/aurral-plugins)](https://github.com/lklynet/aurral-plugins)
- [[Aurral upstream](https://github.com/lklynet/aurral)](https://github.com/lklynet/aurral)

I currently maintain a NixOS deployment using the Lidarr, Metadata, and Organizer plugins, and I would be interested in helping investigate or implement this feature.

**Before drafting a PR, I would particularly appreciate input from the Aurral module and `aurralPlugins` maintainers on whether this belongs in nixpkgs and which upstream integration mechanism would be appropriate.**

CC Maintainers: @staticdev @booxter

---
GitHub: https://github.com/NixOS/nixpkgs/issues/602320
