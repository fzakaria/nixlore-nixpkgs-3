From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jellystat: 1.1.12 -> 2.0.1
Date: Sun, 13 Dec 2026 08:04:37 +0000
Message-ID: <601738.patch.dc99d0cb8a5b@nixpkgs.nixlore.dev>
In-Reply-To: <601738@nixpkgs.nixlore.dev>
References: <601738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601738/commits/dc99d0cb8a5bbfb4aac818864bf692171a7654b4
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jellystat v2 is a rewrite with a .NET backend and a Next.js UI, and moved to the JellyStat organisation. The UI is packaged separately as jellystat-ui. The licence changed from MIT to GPL-3.0-only.

Changelog: https://github.com/JellyStat/JellyStat-API-Core/releases/tag/v2.0.1
---
 doc/release-notes/rl-2705.section.md          |   7 +
 pkgs/by-name/je/jellystat/deps.json           | 402 ++++++++++++++++++
 .../jellystat/nixpkgs-paths-and-updates.patch |  47 ++
 pkgs/by-name/je/jellystat/package.nix         |  84 ++--
 4 files changed, 501 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/je/jellystat/deps.json
 create mode 100644 pkgs/by-name/je/jellystat/nixpkgs-paths-and-updates.patch

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index f15fe0add983..d6d3175efa4b 100644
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
index 000000000000..ba337a5924d4
--- /dev/null
+++ b/pkgs/by-name/je/jellystat/deps.json
@@ -0,0 +1,402 @@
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
+    "version": "10.0.1",
+    "hash": "sha256-scog3IHw0HFhZ3D4vHlKIwsdMHBNvJcHUIiV1UE3tAw="
+  },
+  {
+    "pname": "EFCore.BulkExtensions.PostgreSql",
+    "version": "10.0.1",
+    "hash": "sha256-SpESaoMWoIBBPWwwJGSYTfDiZoi2+LPGdHeV2Efce18="
+  },
+  {
+    "pname": "ExCSS",
+    "version": "4.3.1",
+    "hash": "sha256-nNn5+YEaqKSULhtDsImNEyndU/MHna7VpZNUExmo80o="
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
+    "version": "14.2.0",
+    "hash": "sha256-cEkZAAu4L+brtdCtvKYRP6hTt10boEtfAwZBbJsiAww="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Linux",
+    "version": "14.2.0",
+    "hash": "sha256-fBG1Zump6wSqMkThfcd3pU7T5EL6zoZy9ZZolqhMWME="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.macOS",
+    "version": "14.2.0",
+    "hash": "sha256-IpegqPf0off+ZVcc+Z8bhnjnwuyEB6XYNtUI0jFO00I="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Win32",
+    "version": "14.2.0",
+    "hash": "sha256-wj5Q6O56SZWo/oVFrQDssT3//6oXgX0xrDIdTmf5POM="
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
+    "version": "10.0.12",
+    "hash": "sha256-IU/+veKQnThKpmOxuZLV9dCcnDL3ENlVMFb66EzNdfs="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.OpenApi",
+    "version": "10.0.12",
+    "hash": "sha256-wgFQ5FKNBHSL2RH/mXaOLbLMdL2IryDyC9bKDXL3w+U="
+  },
+  {
+    "pname": "Microsoft.Bcl.Cryptography",
+    "version": "10.0.2",
+    "hash": "sha256-+OYtcWsd1qZcEXadYeA4t6+pyADg1APQCxpKUtP002M="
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
+    "version": "10.0.4",
+    "hash": "sha256-V3Vwl1MtVMRTPo7a9lAgs6UaeMnFV3eEsKnLyPaPMHA="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Abstractions",
+    "version": "10.0.12",
+    "hash": "sha256-a11Hrsmscf9c9CSCEMuqgQvUAxv4+rxo1UQKiq06Z9E="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Analyzers",
+    "version": "10.0.12",
+    "hash": "sha256-zzmR8wvC/Cv8CMNymH+l7sTf2ZBusYcSM8QXL4KbJxQ="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Design",
+    "version": "10.0.12",
+    "hash": "sha256-ELwF0de3m7iO5RZZBMJEyjzjgn7PyswFdPmMFQuqk+8="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Relational",
+    "version": "10.0.12",
+    "hash": "sha256-mTqJgn7ceg0204YefpZa9PNFcX8CFUhB/D807gh8V5I="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Relational",
+    "version": "10.0.3",
+    "hash": "sha256-R7drIYehRV6c3W3VV7JHs9w6kwqFvkM83IkcaX82sDM="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Relational",
+    "version": "10.0.4",
+    "hash": "sha256-WwGoCwNxDXyqfBvUX9fGa/6X+yiDBuE7hf3csU78+Os="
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
+    "pname": "Microsoft.Extensions.DependencyModel",
+    "version": "10.0.12",
+    "hash": "sha256-tHviUAsJyfG4vHsZPqqnpRXoIYsN+1pDsD9Fss6zF/8="
+  },
+  {
+    "pname": "Microsoft.Extensions.Hosting.WindowsServices",
+    "version": "10.0.12",
+    "hash": "sha256-YOdT8Ul5yOsNkTvp3bbRbd9KdOerNUi4kEvfRvMvd/I="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.Abstractions",
+    "version": "8.23.0",
+    "hash": "sha256-zifppQ3IMcUZvypp0B7LLAShjGSf2jUReA3jRnTPC7s="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.JsonWebTokens",
+    "version": "8.23.0",
+    "hash": "sha256-R+IgPejqaH61agVBHOEP2eiieVbyrM7wTvKqLA24XZo="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.Logging",
+    "version": "8.23.0",
+    "hash": "sha256-9Ho55VVVAsXmWuUQXKuGh83Gz6mO4uQR86Gnjb+SVSo="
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
+    "version": "8.23.0",
+    "hash": "sha256-Tkkc4HFS/Fw6Z6jqUKuI8TSLGYutTs+r1mAvXuJQ6fc="
+  },
+  {
+    "pname": "Microsoft.OpenApi",
+    "version": "2.12.0",
+    "hash": "sha256-B42H4dhWZye4EID+Xr6X8jh5n0XcNwncX6iShkyiKic="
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
+    "version": "10.0.3",
+    "hash": "sha256-ddCXCSOoyfy7035OvnL+4LEDYqHjZyPoZ3ffG2coMW0="
+  },
+  {
+    "pname": "Npgsql.EntityFrameworkCore.PostgreSQL",
+    "version": "10.0.3",
+    "hash": "sha256-2ImviEfJ21Dk7pjLJRFCndi5fqDLOl4gkmtGxH3O48Q="
+  },
+  {
+    "pname": "Scalar.AspNetCore",
+    "version": "2.17.14",
+    "hash": "sha256-AOtKz3UOvg9yVVLOZoZmU/zWm19Eu7DExPvuoCN5aSI="
+  },
+  {
+    "pname": "ShimSkiaSharp",
+    "version": "5.2.3",
+    "hash": "sha256-ByxOSD1i8uqeHu/yBl9g12Hx2HBeDVm3Yrce96b5+lg="
+  },
+  {
+    "pname": "SkiaSharp",
+    "version": "4.148.0",
+    "hash": "sha256-HbeLR5Nc3tBtOoZBSUPXFLrEsznJIj0WiGDu71mD68c="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Linux",
+    "version": "4.148.0",
+    "hash": "sha256-HXm+t5/1Wd16MZaYPJlMjzUkHhhJHid2mwD7MPfWbTs="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.macOS",
+    "version": "4.148.0",
+    "hash": "sha256-2IGAz4c3xV4cHw6H7kK4wWs9PELAnGmqtTRYxbLFTDA="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Win32",
+    "version": "4.148.0",
+    "hash": "sha256-vy7F1FR44BqybBGx/GHw7kjIKpwuwl7BBUaCrtEz/0c="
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
+    "version": "5.2.3",
+    "hash": "sha256-dNPVKZfoGltIGB0/FjJb7R9gjIMIoZH+JyK7qrBdk3s="
+  },
+  {
+    "pname": "Svg.Custom",
+    "version": "5.2.3",
+    "hash": "sha256-fbcYHwIGagcAkrf2c2l1YX+Q0Un/lOSg9S3yoegQowc="
+  },
+  {
+    "pname": "Svg.Model",
+    "version": "5.2.3",
+    "hash": "sha256-YSZVS1/IO+ek/VKuIZ39DqEZsJMHZEDWN4WbuC+VfKU="
+  },
+  {
+    "pname": "Svg.SceneGraph",
+    "version": "5.2.3",
+    "hash": "sha256-0g3/jeSZpN1JQapVCQuCmwQVBk5oB/zvqFG5GQkZpu4="
+  },
+  {
+    "pname": "Svg.Skia",
+    "version": "5.2.3",
+    "hash": "sha256-0lV4e3V/HeMzr/YCeVbvn7xzrsPrgJNJxOraUBnq0aI="
+  },
+  {
+    "pname": "Swashbuckle.AspNetCore.SwaggerUI",
+    "version": "10.3.0",
+    "hash": "sha256-+ulNdMXoRT4tolOqD+uokroWVteH2HHtRDqzZyOo3N0="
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
+    "pname": "System.IdentityModel.Tokens.Jwt",
+    "version": "8.23.0",
+    "hash": "sha256-ryxGTme+3DxKafyudEWA5GoUQwTRz9C2viDS9I3OkYQ="
+  },
+  {
+    "pname": "System.IO.Hashing",
+    "version": "7.0.0",
+    "hash": "sha256-qSnksoYgYj7yui822gJh/xdww0D6zjkCR9zyE9CqNG4="
+  },
+  {
+    "pname": "System.Linq.Dynamic.Core",
+    "version": "1.7.4",
+    "hash": "sha256-rhTPFvYyAD/ZYuKCiv166i7T/VkYyGoVVqv06MnZWwI="
+  },
+  {
+    "pname": "System.ServiceProcess.ServiceController",
+    "version": "10.0.12",
+    "hash": "sha256-gMjdlmK1QOhNXN7wu19MhQB4Re4grwMOz6uz/E8IU5E="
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
index 1b8e538c4e05..f5df7bea276c 100644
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
+  version = "2.0.1";
 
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
+    hash = "sha256-TcFhAGgz5FbVHTMcGGOJYcdVajbJoivVVp/mSJKi1FE=";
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
