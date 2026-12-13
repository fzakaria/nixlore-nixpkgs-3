From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jellystat: 1.1.12 -> 2.0.3
Date: Sun, 13 Dec 2026 08:04:37 +0000
Message-ID: <601738.patch.398b742562a7@nixpkgs.nixlore.dev>
In-Reply-To: <601738@nixpkgs.nixlore.dev>
References: <601738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601738/commits/398b742562a75fdc9c2f889e6fc68b9c2c5529f5
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jellystat v2 is a rewrite with a .NET backend and a Next.js UI, and moved to the JellyStat organisation. The UI is packaged separately as jellystat-ui. The licence changed from MIT to GPL-3.0-only.

Changelog: https://github.com/JellyStat/JellyStat-API-Core/releases/tag/v2.0.3
---
 doc/release-notes/rl-2705.section.md          |   7 +
 pkgs/by-name/je/jellystat/deps.json           | 592 ++++++++++++++++++
 .../jellystat/nixpkgs-paths-and-updates.patch |  47 ++
 pkgs/by-name/je/jellystat/package.nix         |  84 +--
 4 files changed, 691 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/je/jellystat/deps.json
 create mode 100644 pkgs/by-name/je/jellystat/nixpkgs-paths-and-updates.patch

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 9638d0ec3e0a..5c4b5a65cf19 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -19,6 +19,13 @@
   It drops the configuration wizard, renames the per-second hook `on-<cycle>-running` to `on-<cycle>-tick`, and changes the JSON-RPC wire, so a running server must be restarted after upgrading.
   See the [release notes](https://github.com/pimalaya/comodoro/releases/tag/v3.0.0) and the [migration guide](https://github.com/pimalaya/comodoro/blob/v3.0.0/MIGRATION.md).
 
+- `jellystat` has been updated from 1.1.12 to 2.0.1, a rewrite with a .NET backend and a new web interface, which moved to [JellyStat/Jellystat](https://github.com/JellyStat/Jellystat).
+  Jellystat v2 needs a new database: only the watch history carries over, by restoring a v1 backup in v2. Take a backup in v1 before upgrading.
+  Its configuration variables changed too, for example `JWT_SECRET` is now `JWT_KEY` and the `POSTGRES_*` variables are now `DB_*`.
+  The licence changed from MIT to GPL-3.0-only.
+  The web interface is packaged separately as `jellystat-ui`, which follows upstream's UI releases.
+  NixOS users should read the release notes for `services.jellystat` and the [upstream migration guide](https://github.com/JellyStat/Jellystat#migrating-from-v1).
+
 - `dotnet-{sdk,runtime,aspnetcore}` have been updated from version 8 to 10, to match the current LTS release.
 
 - `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
diff --git a/pkgs/by-name/je/jellystat/deps.json b/pkgs/by-name/je/jellystat/deps.json
new file mode 100644
index 000000000000..e2b6932a992d
--- /dev/null
+++ b/pkgs/by-name/je/jellystat/deps.json
@@ -0,0 +1,592 @@
+[
+  {
+    "pname": "BCrypt.Net-Next",
+    "version": "4.2.0",
+    "hash": "sha256-dqDg0iQQUjncCN+bIASlsrxt4oEfyg/JkPu34wSRpc4="
+  },
+  {
+    "pname": "dotnet-ef",
+    "version": "9.0.0",
+    "hash": "sha256-/Ru/H2WXX/SCqF2s0M1DJkaw+6Nikm+ccrveqiOXggA="
+  },
+  {
+    "pname": "EFCore.BulkExtensions.Core",
+    "version": "10.0.2",
+    "hash": "sha256-bGtFOS3Tz+XZN3aHvGMEmyuACIpvot5g3OUPFh0fsBo="
+  },
+  {
+    "pname": "EFCore.BulkExtensions.PostgreSql",
+    "version": "10.0.2",
+    "hash": "sha256-ds2jG6Xsw3A4xMN0kaarhFio8LZHZbUsh9Sd4WvESD0="
+  },
+  {
+    "pname": "ExCSS",
+    "version": "4.3.2",
+    "hash": "sha256-lbTVYhePCanRJN5u2J4bHUiwO3dQL6I3NCgQF4dnwSs="
+  },
+  {
+    "pname": "Gridify",
+    "version": "2.20.0",
+    "hash": "sha256-wpWwFpvjLafGQUP6NhgOwxquef4wOIkQkMTCxo9AVMM="
+  },
+  {
+    "pname": "Gridify.EntityFramework",
+    "version": "2.20.0",
+    "hash": "sha256-wOxZyTeBr4lL8AArvWQsJEJjHOfV2qwrT6+3o2zOoQw="
+  },
+  {
+    "pname": "HarfBuzzSharp",
+    "version": "14.4.0",
+    "hash": "sha256-horE7SV/T49emdszMK1iB5y9w33RNfPajkhphnchcRA="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Linux",
+    "version": "14.4.0",
+    "hash": "sha256-RuOmTthKxx5Rnyfk6MCHgv99lTZcuL0clD5QMgPt62U="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.macOS",
+    "version": "14.4.0",
+    "hash": "sha256-qyltT/jBWNpmQ4ay413LZ1XFOvENpF9YlSxmuJ3wnUQ="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Win32",
+    "version": "14.4.0",
+    "hash": "sha256-Oe0mM9KT3CvGaNhir/22Yps+GiuT14cOdt0tFWypzo8="
+  },
+  {
+    "pname": "Humanizer.Core",
+    "version": "2.14.1",
+    "hash": "sha256-EXvojddPu+9JKgOG9NSQgUTfWq1RpOYw7adxDPKDJ6o="
+  },
+  {
+    "pname": "MedallionTopologicalSort",
+    "version": "1.0.0",
+    "hash": "sha256-pWRZ4ZEDmljvUsfm0lFRoniDmAGnap2SlbgviuBSChE="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.Authentication.JwtBearer",
+    "version": "10.0.16",
+    "hash": "sha256-WgnX9GhkpJ50IED1qMguwu5oVg2K9OjoPlQs9R/PuQ8="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.OpenApi",
+    "version": "10.0.16",
+    "hash": "sha256-5b4xWGnACUNl2NRT3fjC4nXSPJHqbigX6giYERrpor8="
+  },
+  {
+    "pname": "Microsoft.Bcl.Cryptography",
+    "version": "10.0.16",
+    "hash": "sha256-lAKHXw65+4xKMUsz9p5ARt1HH7FjpoaaWUjl+awR2Xs="
+  },
+  {
+    "pname": "Microsoft.Build.Framework",
+    "version": "17.11.31",
+    "hash": "sha256-YS4oASrmC5dmZrx5JPS7SfKmUpIJErlUpVDsU3VrfFE="
+  },
+  {
+    "pname": "Microsoft.Build.Framework",
+    "version": "18.0.2",
+    "hash": "sha256-fO31KAdDs2J0RUYD1ov9UB3ucsbALan7K0YdWW+yg7A="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Analyzers",
+    "version": "3.11.0",
+    "hash": "sha256-hQ2l6E6PO4m7i+ZsfFlEx+93UsLPo4IY3wDkNG11/Sw="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Common",
+    "version": "5.0.0",
+    "hash": "sha256-g4ALvBSNyHEmSb1l5TFtWW7zEkiRmhqLx4XWZu9sr2U="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.CSharp",
+    "version": "5.0.0",
+    "hash": "sha256-ctBCkQGFpH/xT5rRE3xibu9YxPD108RuC4a4Z25koG8="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.CSharp.Workspaces",
+    "version": "5.0.0",
+    "hash": "sha256-yWVcLt/f2CouOfFy966glGdtSFy+RcgrU1dd9UtlL/Q="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Workspaces.Common",
+    "version": "5.0.0",
+    "hash": "sha256-Bir5e1gEhgQQ6upQmVKQHAKLRfenAu60DAzNupNnZsQ="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Workspaces.MSBuild",
+    "version": "5.0.0",
+    "hash": "sha256-+58+iqTayTiE0pDaog1U8mjaDA8bNNDLA8gjCQZZudo="
+  },
+  {
+    "pname": "Microsoft.Data.Sqlite.Core",
+    "version": "10.0.12",
+    "hash": "sha256-Xo7TUwBtrfVdXH9W0jcyHCC7EMeGJi5rJVJnVuEDYzI="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore",
+    "version": "10.0.12",
+    "hash": "sha256-fp+YNwzgQXjXBNG8ajuGvaHCVCMPHkh+T6Zm8suDI/U="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore",
+    "version": "10.0.15",
+    "hash": "sha256-uCkN9EleygFbz+2KXI/gUY3wSEzs6sTB6Kg5YoEe+K4="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore",
+    "version": "10.0.16",
+    "hash": "sha256-oiTWRnXit+189aGVJH+EduxKz8QUsLwLfVFhCVrLeIQ="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Abstractions",
+    "version": "10.0.12",
+    "hash": "sha256-a11Hrsmscf9c9CSCEMuqgQvUAxv4+rxo1UQKiq06Z9E="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Abstractions",
+    "version": "10.0.15",
+    "hash": "sha256-acApi+wqAxIjaWYw7yJEZNWHITACPyKb9X5159QiQoQ="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Abstractions",
+    "version": "10.0.16",
+    "hash": "sha256-HoOARkr14wR9uaLvDM+FYd+LjCdj8bEF23xwOIEXxCA="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Analyzers",
+    "version": "10.0.12",
+    "hash": "sha256-zzmR8wvC/Cv8CMNymH+l7sTf2ZBusYcSM8QXL4KbJxQ="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Analyzers",
+    "version": "10.0.15",
+    "hash": "sha256-wHUXVh6QaGQHME7IgUB6aoODVN65ykTYebUogDq96kc="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Analyzers",
+    "version": "10.0.16",
+    "hash": "sha256-AUFjTaisGYDw1Ra4yBP4AgGj2oG4cL/mAC4MGPvMpvs="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Design",
+    "version": "10.0.16",
+    "hash": "sha256-6k2TY4EuKKIYsbXg5npGUddvUlwvKOi0qY5nb4OaXlY="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Relational",
+    "version": "10.0.12",
+    "hash": "sha256-mTqJgn7ceg0204YefpZa9PNFcX8CFUhB/D807gh8V5I="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Relational",
+    "version": "10.0.15",
+    "hash": "sha256-BPJnyfoE/8lXaavf3JY8DeoGGp1H6H2EqKlvHwMB5CE="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Relational",
+    "version": "10.0.16",
+    "hash": "sha256-yu8tfqF+KFDRwXE12gJhee2W+MbWxAoz4JfzWtWVm+w="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Sqlite",
+    "version": "10.0.12",
+    "hash": "sha256-kUNFwnuSlORTFGcKwf81ENcRI8iU5t86kQsDE9O5qgc="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Sqlite.Core",
+    "version": "10.0.12",
+    "hash": "sha256-vGhLhEyux3xF/mQ1ZUtOqR1tZlpV+av48zFxBGHSvzE="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration",
+    "version": "11.0.1",
+    "hash": "sha256-xr3LHVxMCaOTxrn4R951GAuDbl/vgVo4CdB4fNXBVxk="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.Abstractions",
+    "version": "11.0.1",
+    "hash": "sha256-pdQPEZdarggOmd/QtVx3FtC/WnPXlDH0wYAraW2xZ5g="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.Binder",
+    "version": "11.0.1",
+    "hash": "sha256-uar9anjbQmV6MCCJMkBCkIZw13yLN1YDAVon7jYwzDk="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.CommandLine",
+    "version": "11.0.1",
+    "hash": "sha256-WuebytsQIUKrOADpq2eT4pTPUyhgm40nYrpgbN8l+FM="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.EnvironmentVariables",
+    "version": "11.0.1",
+    "hash": "sha256-EQlOy79wkVFeI9jE+0A549zJZevrVtEvSsfPcpU+Rdk="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.FileExtensions",
+    "version": "11.0.1",
+    "hash": "sha256-y2yeZlERBOewFFpyXmdFXqSCsgEq/DhFGyWJby08OWI="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.Json",
+    "version": "11.0.1",
+    "hash": "sha256-nySJniBb/uol8p1/2U6ydN3HM5tEhC9MBAqqjZhmWHI="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.UserSecrets",
+    "version": "11.0.1",
+    "hash": "sha256-281Ez2g2K+a9jtqBr7T65eBCZJaCNlR6yo1ttsx3R8Q="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection",
+    "version": "11.0.1",
+    "hash": "sha256-4HZbSrFdwkcVsAnoKHtzu/lfrquEm5QB7/R1lNiA7uk="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
+    "version": "11.0.1",
+    "hash": "sha256-qGL36lEnwNe/gv008CylobIkatpuwYd7pFAbHqnJgr4="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyModel",
+    "version": "10.0.12",
+    "hash": "sha256-tHviUAsJyfG4vHsZPqqnpRXoIYsN+1pDsD9Fss6zF/8="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyModel",
+    "version": "10.0.16",
+    "hash": "sha256-dqzsslYPPEIyU9zfx24OiFvL1Y1Zukgjh+wuzIZqlpM="
+  },
+  {
+    "pname": "Microsoft.Extensions.Diagnostics",
+    "version": "11.0.1",
+    "hash": "sha256-vAdN9QU9I+SF3c8muAE5KP0l/gerOr6f+JCVuBzcUyg="
+  },
+  {
+    "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
+    "version": "11.0.1",
+    "hash": "sha256-6XFaxdsKjCk570U4XTzXLnvU4bixDAT4r6tDyVSJZzw="
+  },
+  {
+    "pname": "Microsoft.Extensions.FileProviders.Abstractions",
+    "version": "11.0.1",
+    "hash": "sha256-xCVpJwOrcip8SZoypKEanU6QNiav6YDt91o5uHeMyaY="
+  },
+  {
+    "pname": "Microsoft.Extensions.FileProviders.Physical",
+    "version": "11.0.1",
+    "hash": "sha256-XgfuG/AKZugYLt2tMNw1nuskLAUUpW80czJEXg++zvE="
+  },
+  {
+    "pname": "Microsoft.Extensions.FileSystemGlobbing",
+    "version": "11.0.1",
+    "hash": "sha256-9jb1nV78nmttLeaR4Fd5OZvMC47ZdvxsaoAV0K9FcV8="
+  },
+  {
+    "pname": "Microsoft.Extensions.Hosting",
+    "version": "11.0.1",
+    "hash": "sha256-gT/KkhmC8PAhrtnqxzlsveQafFVlXzSlF1ecaGRyV0M="
+  },
+  {
+    "pname": "Microsoft.Extensions.Hosting.Abstractions",
+    "version": "11.0.1",
+    "hash": "sha256-E1/6MNGCK5gQ8KYiw5XtNQG3J0yWzMRF/m8K+0fsOx8="
+  },
+  {
+    "pname": "Microsoft.Extensions.Hosting.WindowsServices",
+    "version": "11.0.1",
+    "hash": "sha256-H8WfG3GxMFFtaS1G+MBTQA/cDggXblGiSLgqyzhdC+U="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging",
+    "version": "11.0.1",
+    "hash": "sha256-5zBb2etiXydryfgelMZgtD5UvjRR3UtgAsvZFpvX/+c="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Abstractions",
+    "version": "11.0.1",
+    "hash": "sha256-wPoRE4iDShvdXBs4KT57oYrulIZIyuROt3lKaFxWqlY="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Configuration",
+    "version": "11.0.1",
+    "hash": "sha256-yE9pzE3YiyLHlqB/QW+y3g15TInWUAGcbIqI4IraS28="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Console",
+    "version": "11.0.1",
+    "hash": "sha256-ow47QUOeeQsqdJd1tVi83VPkUwPnc5YcRBJUM7pKQb0="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Debug",
+    "version": "11.0.1",
+    "hash": "sha256-FkxNvUo6wTUhTRimHGSjsQpGGJ/o7NqL4uDvZZlTzmE="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.EventLog",
+    "version": "11.0.1",
+    "hash": "sha256-Q9J+ujRIcCcsTi5+DL83Q6238HSWuV7TiPiZEcyJKl8="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.EventSource",
+    "version": "11.0.1",
+    "hash": "sha256-Y54Oa5lL9QGUKyrwUnJrKMRBODea7PgDRQ8dLgY4Hac="
+  },
+  {
+    "pname": "Microsoft.Extensions.Options",
+    "version": "11.0.1",
+    "hash": "sha256-bczdSmR5fLSlwVuIwABfX92YIZm3xZrsBUxHNVtuW6Q="
+  },
+  {
+    "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
+    "version": "11.0.1",
+    "hash": "sha256-VpA9jGr2g09qKGxeq/DTl2/bDrC1BhwqJoGQTRPY6SU="
+  },
+  {
+    "pname": "Microsoft.Extensions.Primitives",
+    "version": "11.0.1",
+    "hash": "sha256-UVOM6OreLiIJ03R9DqK750A4/DqWEPcRatq3Efe2PrQ="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.Abstractions",
+    "version": "8.25.0",
+    "hash": "sha256-N+0/hasUF6fGSfxsy4PsWSoU91RFBrON9CqMVwgiA64="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.JsonWebTokens",
+    "version": "8.25.0",
+    "hash": "sha256-MOj90SXhZEYOTAdPzySYr7rcamwe5pWH+1iXXXPQ/WA="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.Logging",
+    "version": "8.25.0",
+    "hash": "sha256-ZqX/gDP6Lk2ARDxV5LkgqGfQBXecQtqhod88bctTyc4="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.Protocols",
+    "version": "8.19.2",
+    "hash": "sha256-soADEUQsOp1Hytt1qLo+jOOeq7uy7I7tUOWogXeQXFY="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.Protocols.OpenIdConnect",
+    "version": "8.19.2",
+    "hash": "sha256-uSrN5xlG+SXlxg4NACFU2FSlC3V3hYojdhU8lUc687o="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.Tokens",
+    "version": "8.25.0",
+    "hash": "sha256-PiyWX/ox4jpK/dx3rRJc0PQWn9g/53cMLQJQfGBesuI="
+  },
+  {
+    "pname": "Microsoft.OpenApi",
+    "version": "2.13.0",
+    "hash": "sha256-83e1TBWbfn9H6FhzkGZsud/4u05Vr4LE7byQ0cDS+UM="
+  },
+  {
+    "pname": "Microsoft.VisualStudio.Azure.Containers.Tools.Targets",
+    "version": "1.23.0",
+    "hash": "sha256-9XfEk8iYkrOpuxBVLECcirUt/xVlVtuE6sou7G1UuQE="
+  },
+  {
+    "pname": "Microsoft.VisualStudio.SolutionPersistence",
+    "version": "1.0.52",
+    "hash": "sha256-KZGPtOXe6Hv8RrkcsgoLKTRyaCScIpQEa2NhNB3iOXw="
+  },
+  {
+    "pname": "Mono.TextTemplating",
+    "version": "3.0.0",
+    "hash": "sha256-VlgGDvgNZb7MeBbIZ4DE2Nn/j2aD9k6XqNHnASUSDr0="
+  },
+  {
+    "pname": "NetTopologySuite",
+    "version": "2.6.0",
+    "hash": "sha256-HxcqD0KfYhRt0jlGQSU6T+D6HF29yckqg3PEPHygRc4="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "13.0.4",
+    "hash": "sha256-8JCB1FdAW681qXP6DFDWvycu1oPyVoxaYgpJ2pUvZSk="
+  },
+  {
+    "pname": "NextjsStaticHosting.AspNetCore",
+    "version": "0.9.3-preview",
+    "hash": "sha256-hsd6IVWsjQpyTDioS8DYIol5oOHvZ0vkMtizXmmFhqc="
+  },
+  {
+    "pname": "Npgsql",
+    "version": "10.0.4",
+    "hash": "sha256-PvITSjbXqZo7LYlE2Hb5wZxowCrHrFzl9IJ5DS8yULU="
+  },
+  {
+    "pname": "Npgsql.EntityFrameworkCore.PostgreSQL",
+    "version": "10.0.4",
+    "hash": "sha256-jUUnfTzXGwkBPzfiA/xWlzZ1s18pw6VXABfn0O99NqY="
+  },
+  {
+    "pname": "Scalar.AspNetCore",
+    "version": "3.5.0",
+    "hash": "sha256-E76ILdXjXA6sLu5dG8gkGhWvmpnQMkWLQJG0H5geQmo="
+  },
+  {
+    "pname": "ShimSkiaSharp",
+    "version": "5.2.5",
+    "hash": "sha256-jRLteuKEjpsHzHFnUPTyqDOqetLUBRkKWdWAesCf/bY="
+  },
+  {
+    "pname": "SkiaSharp",
+    "version": "4.159.0",
+    "hash": "sha256-vtC9Dc9Wc0GboLeHd7GogqBno6eurQ7ZxjlLZj+edwo="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Linux",
+    "version": "4.159.0",
+    "hash": "sha256-oudhN3DC5mFYG5U/KJ4jj5dWrB2pU88INv4dLA2SNBA="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.macOS",
+    "version": "4.159.0",
+    "hash": "sha256-LXJs07d0Xw1TrHq9XJATusQyktf94ms2gxArCMIAbo8="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Win32",
+    "version": "4.159.0",
+    "hash": "sha256-oM3zIwr8ysUgDrSpgsnfsgO1mWBuB6MH9VVPmMyHa3Q="
+  },
+  {
+    "pname": "SQLitePCLRaw.bundle_e_sqlite3",
+    "version": "2.1.12",
+    "hash": "sha256-qaBua1oxP27zZ1+RmX0BKt7/6KqeH/1p7Uak5oWwVOE="
+  },
+  {
+    "pname": "SQLitePCLRaw.core",
+    "version": "2.1.12",
+    "hash": "sha256-rwaQQTj/ptyVpZkTPWTSVHFtb6zHVDprO5EHk9rp3KU="
+  },
+  {
+    "pname": "SQLitePCLRaw.lib.e_sqlite3",
+    "version": "3.53.3",
+    "hash": "sha256-cstyR3khjgJIM6IeKQPHlanpDAv6AVIPJ5kMNkE/MtQ="
+  },
+  {
+    "pname": "SQLitePCLRaw.provider.e_sqlite3",
+    "version": "2.1.12",
+    "hash": "sha256-3ysycZkuXXGRhsRnHjz0+GWAl8FUy81BSUq1lMWZdZU="
+  },
+  {
+    "pname": "Svg.Animation",
+    "version": "5.2.5",
+    "hash": "sha256-cam3iztaJ7FdTDor6/4mJ5Nv8UoclU6EcR9vc2Ij8WE="
+  },
+  {
+    "pname": "Svg.Custom",
+    "version": "5.2.5",
+    "hash": "sha256-y7z7R/JY9qyARLIB3axBkhMlL86ADrAwMWRgVx/tWUU="
+  },
+  {
+    "pname": "Svg.Model",
+    "version": "5.2.5",
+    "hash": "sha256-U8InR8RlhHnZ8JE1DrbqzPGy7OFQ02vSTlX7zpQ2HtU="
+  },
+  {
+    "pname": "Svg.SceneGraph",
+    "version": "5.2.5",
+    "hash": "sha256-1M9gMLq33j8ru1pKW8HIa48IFR+eHYDm+vLrHaUCUZA="
+  },
+  {
+    "pname": "Svg.Skia",
+    "version": "5.2.5",
+    "hash": "sha256-JUpK+kuuryUjYoDiWwEWjb/+XQPSKmu+/aVcqPy7nuM="
+  },
+  {
+    "pname": "Swashbuckle.AspNetCore.SwaggerUI",
+    "version": "11.0.1",
+    "hash": "sha256-dA4f3QgLP2YTPmYxPJf8Uqrz7+ypV3DPmhfn23jpIGc="
+  },
+  {
+    "pname": "System.CodeDom",
+    "version": "6.0.0",
+    "hash": "sha256-uPetUFZyHfxjScu5x4agjk9pIhbCkt5rG4Axj25npcQ="
+  },
+  {
+    "pname": "System.Composition",
+    "version": "9.0.0",
+    "hash": "sha256-FehOkQ2u1p8mQ0/wn3cZ+24HjhTLdck8VZYWA1CcgbM="
+  },
+  {
+    "pname": "System.Composition.AttributedModel",
+    "version": "9.0.0",
+    "hash": "sha256-a7y7H6zj+kmYkllNHA402DoVfY9IaqC3Ooys8Vzl24M="
+  },
+  {
+    "pname": "System.Composition.Convention",
+    "version": "9.0.0",
+    "hash": "sha256-tw4vE5JRQ60ubTZBbxoMPhtjOQCC3XoDFUH7NHO7o8U="
+  },
+  {
+    "pname": "System.Composition.Hosting",
+    "version": "9.0.0",
+    "hash": "sha256-oOxU+DPEEfMCuNLgW6wSkZp0JY5gYt44FJNnWt+967s="
+  },
+  {
+    "pname": "System.Composition.Runtime",
+    "version": "9.0.0",
+    "hash": "sha256-AyIe+di1TqwUBbSJ/sJ8Q8tzsnTN+VBdJw4K8xZz43s="
+  },
+  {
+    "pname": "System.Composition.TypedParts",
+    "version": "9.0.0",
+    "hash": "sha256-F5fpTUs3Rr7yP/NyIzr+Xn5NdTXXp8rrjBnF9UBBUog="
+  },
+  {
+    "pname": "System.Diagnostics.DiagnosticSource",
+    "version": "11.0.1",
+    "hash": "sha256-t+67SMfNB74xVlZuqutOBdqYJnPScLxNDtU5kfceHfU="
+  },
+  {
+    "pname": "System.Diagnostics.EventLog",
+    "version": "11.0.1",
+    "hash": "sha256-Jjae0vsSbBY87OyFdcziRDpfwdUJmkowmq/RtBKSumo="
+  },
+  {
+    "pname": "System.IdentityModel.Tokens.Jwt",
+    "version": "8.25.0",
+    "hash": "sha256-1QjlNLZjA+2HuHKTSYBXbTS7QXo3jZBusMR6iVf9DzU="
+  },
+  {
+    "pname": "System.IO.Hashing",
+    "version": "7.0.0",
+    "hash": "sha256-qSnksoYgYj7yui822gJh/xdww0D6zjkCR9zyE9CqNG4="
+  },
+  {
+    "pname": "System.IO.Pipelines",
+    "version": "11.0.1",
+    "hash": "sha256-5RbA4bMe36gqoFbsEllBufSYHU6gcPcgVUJ8luluvVI="
+  },
+  {
+    "pname": "System.Linq.Dynamic.Core",
+    "version": "1.8.1",
+    "hash": "sha256-68XZ+LSSsn5aL5GYiwG4dECFm593AhxzCnLz6GG2040="
+  },
+  {
+    "pname": "System.ServiceProcess.ServiceController",
+    "version": "11.0.1",
+    "hash": "sha256-dI6gWjJLzgFeLiXonYezSGXGQewDAoCitnxT3YS+YBo="
+  },
+  {
+    "pname": "System.Text.Encodings.Web",
+    "version": "11.0.1",
+    "hash": "sha256-KzYZWrNBJK7eTdOKo5SMraGSJfjixqyRvRIX+HHzJEw="
+  },
+  {
+    "pname": "System.Text.Json",
+    "version": "11.0.1",
+    "hash": "sha256-PNinyFe8qRWNXDly6EN4hyhFeSbfXQcOxNS6p2ssQRY="
+  },
+  {
+    "pname": "Yarp.ReverseProxy",
+    "version": "2.1.0",
+    "hash": "sha256-ysi7/JwdOV1aXLA0FvsKwAyiZLSh3n7+/3c3NWu6EiA="
+  }
+]
diff --git a/pkgs/by-name/je/jellystat/nixpkgs-paths-and-updates.patch b/pkgs/by-name/je/jellystat/nixpkgs-paths-and-updates.patch
new file mode 100644
index 000000000000..ec1f40ddad56
--- /dev/null
+++ b/pkgs/by-name/je/jellystat/nixpkgs-paths-and-updates.patch
@@ -0,0 +1,47 @@
+diff --git a/Global.cs b/Global.cs
+index 8625f52..b959224 100644
+--- a/Global.cs
++++ b/Global.cs
+@@ -50,7 +50,10 @@ namespace Jellystat_API_Core
+         public static string? GeoLiteAccountId { get; set; }
+         public static string? GeoLiteLicenseKey { get; set; }
+ 
+-        public static readonly string BackupDirectory = Path.Combine(AppContext.BaseDirectory, "backups");
++        // nixpkgs: the app folder is in the read-only Nix store, so allow keeping backups elsewhere
++        public static readonly string BackupDirectory = Environment.GetEnvironmentVariable("JS_BACKUP_DIR") is { Length: > 0 } backupDir
++            ? Path.GetFullPath(backupDir)
++            : Path.Combine(AppContext.BaseDirectory, "backups");
+         public static string WebUIDirectory { get; set; } = string.Empty;
+         public static readonly HashSet<string> BackupExtensions = new HashSet<string>(StringComparer.OrdinalIgnoreCase) { ".bac", ".json", ".jsonl" };
+ 
+diff --git a/Services/Updates/UpdateCheckService.cs b/Services/Updates/UpdateCheckService.cs
+index 816da3f..c05918c 100644
+--- a/Services/Updates/UpdateCheckService.cs
++++ b/Services/Updates/UpdateCheckService.cs
+@@ -57,6 +57,8 @@ namespace Jellystat_API_Core.Services.Updates
+         /// <summary>Fetches the UI release.json now, bypassing the timer, and refreshes the stored result on success.</summary>
+         public async Task<UIReleaseInfo?> FetchLatestUiAsync(CancellationToken cancellationToken = default)
+         {
++            // nixpkgs: the UI and API come from the Nix store, so never look for or install updates from GitHub
++            return null;
+             var result = await FetchJsonAsync<UIReleaseInfo>(UIReleaseUrl, cancellationToken);
+             if (result.Value != null) LatestUi = result.Value;
+             return result.Value;
+@@ -144,6 +146,8 @@ namespace Jellystat_API_Core.Services.Updates
+ 
+         protected override async Task ExecuteAsync(CancellationToken stoppingToken)
+         {
++            // nixpkgs: the UI and API come from the Nix store, so never look for or install updates from GitHub
++            return;
+             try
+             {
+                 while (!stoppingToken.IsCancellationRequested)
+@@ -172,6 +176,8 @@ namespace Jellystat_API_Core.Services.Updates
+         /// </summary>
+         public async Task<RefreshResult> RefreshAsync(CancellationToken cancellationToken = default)
+         {
++            // nixpkgs: the UI and API come from the Nix store, so never look for or install updates from GitHub
++            return new RefreshResult(true, null, null);
+             await _refreshLock.WaitAsync(cancellationToken);
+             try
+             {
diff --git a/pkgs/by-name/je/jellystat/package.nix b/pkgs/by-name/je/jellystat/package.nix
index 1b8e538c4e05..960026c4b9af 100644
--- a/pkgs/by-name/je/jellystat/package.nix
+++ b/pkgs/by-name/je/jellystat/package.nix
@@ -1,72 +1,78 @@
 {
   lib,
-  buildNpmPackage,
+  buildDotnetModule,
   fetchFromGitHub,
-  makeWrapper,
-  nodejs_24,
+  dotnetCorePackages,
+  fontconfig,
+  makeFontsConf,
+  dejavu_fonts,
+  jellystat-ui,
   nix-update-script,
   nixosTests,
 }:
-buildNpmPackage (finalAttrs: {
+buildDotnetModule (finalAttrs: {
   pname = "jellystat";
-  version = "1.1.12";
+  version = "2.0.3";
 
   __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
-    owner = "CyferShepard";
-    repo = "Jellystat";
-    tag = finalAttrs.version;
-    hash = "sha256-DVWo6zeEOAE3EaCXmN1JYouCvyG1lx4OrJP3BGnjumo=";
+    owner = "JellyStat";
+    repo = "JellyStat-API-Core";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-K76F9S9ttAe18k1LVAp39nbb6T6970KSf1ejBKyCCEo=";
   };
 
   patches = [
-    ./remove-hardcoded-path.patch
+    # Read the backup folder from JS_BACKUP_DIR, and turn off the GitHub update
+    # checks and the in-app UI updater, which writes into the Nix store.
+    ./nixpkgs-paths-and-updates.patch
   ];
 
-  npmDepsFetcherVersion = 2;
+  projectFile = "Jellystat-API-Core.csproj";
+  nugetDeps = ./deps.json;
 
-  npmDepsHash = "sha256-hVvwjm3oY9NBVP98Vf2cBkDY7N9AeIL2PauSuk2NaVM=";
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.aspnetcore_10_0;
 
-  makeCacheWritable = true;
+  executables = [ "Jellystat-API-Core" ];
 
-  nodejs = nodejs_24;
+  # SkiaSharp renders report exports and needs fontconfig to find fonts.
+  runtimeDeps = [ fontconfig ];
 
-  npmPackFlags = [ "--ignore-scripts" ];
-
-  env.NODE_OPTIONS = "--openssl-legacy-provider";
+  makeWrapperArgs = [
+    # The Next.js UI is served from ./wwwroot, relative to the content root.
+    "--chdir"
+    "${placeholder "out"}/lib/jellystat"
+    # Fallback fonts for report exports, like the upstream image installs.
+    "--set-default"
+    "FONTCONFIG_FILE"
+    "${makeFontsConf { fontDirectories = [ dejavu_fonts.minimal ]; }}"
+  ];
 
-  postPatch = ''
-    substituteInPlace backend/server.js \
-      --replace-fail "const PORT = 3000;" "const PORT = Number(process.env.JS_PORT || 3000);"
+  postInstall = ''
+    rm -rf $out/lib/jellystat/wwwroot
+    ln -s ${finalAttrs.passthru.ui} $out/lib/jellystat/wwwroot
   '';
 
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/jellystat $out/bin
-    cp -r . $out/share/jellystat/
-
-    makeWrapper ${nodejs_24}/bin/node $out/bin/jellystat \
-      --chdir $out/share/jellystat \
-      --add-flags $out/share/jellystat/backend/server.js
-
-    runHook postInstall
+  postFixup = ''
+    mv $out/bin/Jellystat-API-Core $out/bin/jellystat
   '';
 
   passthru = {
+    ui = jellystat-ui;
     updateScript = nix-update-script { };
     tests = { inherit (nixosTests) jellystat; };
   };
 
-  meta = with lib; {
-    description = "Jellystat is a free and open source Statistics App for Jellyfin";
-    homepage = "https://github.com/CyferShepard/Jellystat";
-    license = licenses.mit;
-    maintainers = with maintainers; [ mistyttm ];
+  meta = {
+    description = "Statistics app for Jellyfin and Emby";
+    homepage = "https://github.com/JellyStat/Jellystat";
+    changelog = "https://github.com/JellyStat/JellyStat-API-Core/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ mistyttm ];
     mainProgram = "jellystat";
-    platforms = platforms.all;
+    platforms = lib.platforms.linux;
   };
 })
