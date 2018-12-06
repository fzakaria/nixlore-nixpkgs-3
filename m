From: "GlennS" <GlennS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: uwsgi service does not include systemd_logger
Date: Thu, 06 Dec 2018 00:28:14 +0000
Message-ID: <51596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51596
X-GitHub-Login: GlennS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This is probably just a tidying and/or clearing up my confusion issue.

I notice that the _uwsgi_ package includes an option `withSystemd`, which includes the `"systemd_logger"` plugin. It's not clear if this part is working — it doens't look like `basePlugins` is actually used anywhere. https://github.com/NixOS/nixpkgs/blob/18.09/pkgs/servers/uwsgi/default.nix#L63

The _uwsgi_ service ignores this option (defaults to `false`), despite it being a systemd service. https://github.com/NixOS/nixpkgs/blob/18.09/nixos/modules/services/web-servers/uwsgi.nix

`systemd_logger` isn't included as an option in the normal plugins list.

It **does** look like logging for the uwsgi service is sort-of working. `journalctl -u uwsgi` works. Perhaps journald is just picking these up from stdout/stderr? The actual code for _systemd_logger_ makes it look like it doesn't do anything extra. https://github.com/unbit/uwsgi/blob/3149df02ed443131c54ea6afb29fcbb0ed4d1139/plugins/systemd_logger/systemd_logger.c#L13

Using NixPkgs 18.09

### Steps to reproduce

N/A

## Technical details

N/A

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51596
