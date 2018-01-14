From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC][Fun] Prototype Nix 1.12 fetchFromGitHubWithUpdater
Date: Sun, 14 Jan 2018 12:19:39 +0000
Message-ID: <33848.c357507982@nixpkgs.nixlore.dev>
In-Reply-To: <33848@nixpkgs.nixlore.dev>
References: <33848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33848#issuecomment-357507982
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks great, though I would love if it were little more composable:

* We might want to use the `updateScript` but not `fetchFromGitHub`, for example, when there is a [release tarball](https://github.com/NixOS/nixpkgs/blob/b6c696cc6fcacf04d3f99c632b066f7dac9114bb/pkgs/applications/networking/irc/irssi/default.nix#L7-L10).
* It would be also nice to support GitLab, or even selfhosted instances: `https://gitlab.gnome.org/api/v4/projects/GNOME%2Fpolari/repository/tags`.
* I have a [similar patch](https://github.com/NixOS/nixpkgs/pull/33086/files#diff-720cd524d3678af0974a3d2111d3234b) for fetching version data from GNOME release server, it would be spectacular if the `updateScript` could take arbitrary version resolution function.

There are some corner-cases even on GitHub:

* [Dash-to-Dock](https://github.com/micheleg/dash-to-dock/releases) extension has two release branches. The one we want prefixes tags with `extensions.gnome.org-v`, the other uses no prefix.
* Until recently, GNOME projects used `PROJECT_NAME_MAJOR_MINOR_PATCH` format for tags, https://github.com/GNOME/libgdata/releases, some project might do that still.
