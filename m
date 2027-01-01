From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/36] jellyfinPlugins.reports: init at 20
Date: Fri, 01 Jan 2027 03:27:12 +0000
Message-ID: <610036.patch.e3250e2ce71a@nixpkgs.nixlore.dev>
In-Reply-To: <610036@nixpkgs.nixlore.dev>
References: <610036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610036/commits/e3250e2ce71ae3f3b04a5c98da63d2ef19e891e0
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../je/jellyfin/plugins/reports/deps.json     | 137 ++++++++++++++++++
 .../je/jellyfin/plugins/reports/package.nix   |  27 ++++
 2 files changed, 164 insertions(+)
 create mode 100644 pkgs/by-name/je/jellyfin/plugins/reports/deps.json
 create mode 100644 pkgs/by-name/je/jellyfin/plugins/reports/package.nix

diff --git a/pkgs/by-name/je/jellyfin/plugins/reports/deps.json b/pkgs/by-name/je/jellyfin/plugins/reports/deps.json
new file mode 100644
index 000000000000..3a24f278f950
--- /dev/null
+++ b/pkgs/by-name/je/jellyfin/plugins/reports/deps.json
@@ -0,0 +1,137 @@
+[
+  {
+    "pname": "ClosedXML",
+    "version": "0.105.1",
+    "hash": "sha256-QTOxgkhKknuO8iYvbd+LTHXfvf0BtJh955Re/A/rsdg="
+  },
+  {
+    "pname": "ClosedXML.Parser",
+    "version": "2.0.0",
+    "hash": "sha256-hdQBaNy5+lR4xSxu8mggvu3I4st2RRWQbtNxhVhLo38="
+  },
+  {
+    "pname": "Diacritics",
+    "version": "4.1.8",
+    "hash": "sha256-LysXZEoee1Ju3HGivfV4TvdFYzTY+f0cu/IU/FpOnzc="
+  },
+  {
+    "pname": "DocumentFormat.OpenXml",
+    "version": "3.1.1",
+    "hash": "sha256-Ae/OjAGkFU6QlS78eh6qrRJZ9lPRqayOdV/Ao1O178w="
+  },
+  {
+    "pname": "DocumentFormat.OpenXml.Framework",
+    "version": "3.1.1",
+    "hash": "sha256-nmmxTIrtTmROSWkufbfqljGVyl0junW9d1bcAKDr8Mo="
+  },
+  {
+    "pname": "ExcelNumberFormat",
+    "version": "1.1.0",
+    "hash": "sha256-xIrzBWCY2PEjIltpwW2BT1j/KJKOH2qPtvumX+NTZvE="
+  },
+  {
+    "pname": "ICU4N",
+    "version": "60.1.0-alpha.356",
+    "hash": "sha256-1QyOgO7pNMeoEgBtl6o8IG4o91wD2hFUgRI0jM0ltxY="
+  },
+  {
+    "pname": "ICU4N.Transliterator",
+    "version": "60.1.0-alpha.356",
+    "hash": "sha256-RLNwQNVqNz8Omfb/mC/rzQWVq8c7uCnNdG2qi4xJmds="
+  },
+  {
+    "pname": "J2N",
+    "version": "2.0.0",
+    "hash": "sha256-YvtIWErlm2O49hg3lIRm5Ha8/owkQkfMudzuldC3EhA="
+  },
+  {
+    "pname": "Jellyfin.Common",
+    "version": "12.4.0",
+    "hash": "sha256-Jz/cv7F906dtK3RNqvoy278zidLMXBu5Sz0bLQrJYbg="
+  },
+  {
+    "pname": "Jellyfin.Controller",
+    "version": "12.4.0",
+    "hash": "sha256-zbSHWlZL7x+1aMCeB3B3oouJBodeY3rwA2qvagI/+74="
+  },
+  {
+    "pname": "Jellyfin.Data",
+    "version": "12.4.0",
+    "hash": "sha256-x0jez7f1+Erqa7/cpxHZilPfb2hIvfxEurkjNEUplbs="
+  },
+  {
+    "pname": "Jellyfin.Database.Implementations",
+    "version": "12.4.0",
+    "hash": "sha256-kwA5vH2Dir21CTHfJVB0y+7HyCrUQJ9buNd87OQnN2U="
+  },
+  {
+    "pname": "Jellyfin.Extensions",
+    "version": "12.4.0",
+    "hash": "sha256-tenRNluhqYApDVvOM96Q0AiS3L3srcxRyHO+WLr+C+g="
+  },
+  {
+    "pname": "Jellyfin.MediaEncoding.Keyframes",
+    "version": "12.4.0",
+    "hash": "sha256-KOz7k2gPZk2MWX5nbUjwntKKaSljCLt6/gXMcbGllao="
+  },
+  {
+    "pname": "Jellyfin.Model",
+    "version": "12.4.0",
+    "hash": "sha256-+OckdRISZI7iYgst0aqa19rZWrYmDDkdkKo903+VCNQ="
+  },
+  {
+    "pname": "Jellyfin.Naming",
+    "version": "12.4.0",
+    "hash": "sha256-vKJVQfUqXA+sVOmgOLFZ6l4iooDxsSa9p0NNo8veK9g="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore",
+    "version": "10.0.14",
+    "hash": "sha256-ISn7Cc7bF8HUlSniBR5cWsJe3nhS4WvSJlvk0WoVZuU="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Abstractions",
+    "version": "10.0.14",
+    "hash": "sha256-MNijMSsCCksBDQPfMFvEVFZbmRJUoZy4l10V+82Ysmo="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Analyzers",
+    "version": "10.0.14",
+    "hash": "sha256-hJePLMTRCBELmZgMaiYK1GC8nJzpSDOLHLDrJIhltRk="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Relational",
+    "version": "10.0.14",
+    "hash": "sha256-Ra56SY6M7ANJtS07ND72T4rQRWgEEkIJdD9Oow4YY70="
+  },
+  {
+    "pname": "NEbml",
+    "version": "1.1.0.5",
+    "hash": "sha256-MrQLekP6z5y6rfqnCbLefkYv4Fm8di4HqZ/AiYTzBQ4="
+  },
+  {
+    "pname": "Polly",
+    "version": "8.7.0",
+    "hash": "sha256-iMNusWW+4nuIvkNLUaoru23Roe9vpC140TOIHbLvewE="
+  },
+  {
+    "pname": "Polly.Core",
+    "version": "8.7.0",
+    "hash": "sha256-1AT4Xym9hn2Awgul9WErwXk2bBPN58P9XfRExrIPItg="
+  },
+  {
+    "pname": "RBush.Signed",
+    "version": "4.0.0",
+    "hash": "sha256-I8/D35ODjUcseJvI8NXXoPom7lsIBAJEiXtnIKm4Kok="
+  },
+  {
+    "pname": "SixLabors.Fonts",
+    "version": "1.0.0",
+    "hash": "sha256-kyAQcZZOdD50Lo7l7z8qnFMerJjlAV66HNBq7BI6TNM="
+  },
+  {
+    "pname": "System.IO.Packaging",
+    "version": "8.0.1",
+    "hash": "sha256-xf0BAfqQvITompBsvfpxiLts/6sRQEzdjNA3f/q/vY4="
+  }
+]
diff --git a/pkgs/by-name/je/jellyfin/plugins/reports/package.nix b/pkgs/by-name/je/jellyfin/plugins/reports/package.nix
new file mode 100644
index 000000000000..011450f38f7f
--- /dev/null
+++ b/pkgs/by-name/je/jellyfin/plugins/reports/package.nix
@@ -0,0 +1,27 @@
+{
+  fetchFromGitHub,
+  lib,
+  mkPlugin,
+}:
+mkPlugin (finalAttrs: {
+  pname = "jellyfin-plugin-reports";
+  version = "20";
+
+  src = fetchFromGitHub {
+    owner = "jellyfin";
+    repo = "jellyfin-plugin-reports";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dOhDxXAOoU2Dk/eN9Fsxatj9XDt9YcdPy3bWVpd9jew=";
+  };
+
+  projectFile = "Jellyfin.Plugin.Reports/Jellyfin.Plugin.Reports.csproj";
+  nugetDeps = ./deps.json;
+
+  meta = {
+    description = "Generate reports of your media library";
+    homepage = "https://github.com/jellyfin/jellyfin-plugin-reports";
+    changelog = "https://github.com/jellyfin/jellyfin-plugin-reports/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.kybe236 ];
+  };
+})
