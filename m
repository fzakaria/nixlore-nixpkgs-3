From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Multiple buildkite agent support
Date: Fri, 12 Jul 2019 01:09:18 +0000
Message-ID: <59358.c510706478@nixpkgs.nixlore.dev>
In-Reply-To: <59358@nixpkgs.nixlore.dev>
References: <59358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59358#issuecomment-510706478
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lucus16  This will be useful. It will need something added to the release notes though, especially for submodule options which have changed (such as `sshKeyPath`).

It needs a rebase so I tried rebasing the branch on nixos-unstable, but got this error when deploying:

```
building all machine configurations...
error: The option `services.buildkite-agent' in `/home/rodney/ops/nixpkgs/nixos/modules/services/continuous-integration/buildkite-agent.nix' is a prefix of options in `/home/rodney/ops/nixpkgs/nixos/modules/rename.nix'.
(use '--show-trace' to show detailed location information)
```

If I removed the change to `rename.nix`, then I could deploy multiple buildkite agents. I inspected the configs and they look OK.

Backward compatibility for a single-agent config looks good, but I wasn't able to test it.

The documentation string "Attribute set of extra agents." isn't very descriptive. For example, it doesn't say what the attr name does, because each agent entry also has a name.
