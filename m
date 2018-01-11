From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] Home Assistant
Date: Thu, 11 Jan 2018 18:11:00 +0000
Message-ID: <33675.c357013158@nixpkgs.nixlore.dev>
In-Reply-To: <33675@nixpkgs.nixlore.dev>
References: <33675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33675#issuecomment-357013158
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following implements `skip-pip`:
```
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index c2ea5c28229..984925bfd7d 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -19,6 +19,7 @@ python3Packages.buildPythonApplication rec {
   propagatedBuildInputs = with python3Packages; [ astral certifi netifaces pip vincenty webcolors pyyaml yarl
                                                   aiohttp-cors voluptuous async-timeout requests aiohttp jinja2
                                                   pytz chardet setuptools_scm typing git nmap ];
+  makeWrapperArgs = [ "--add-flags --skip-pip" ];
 
 
  #checkInputs = [ python3Packages.pytest python3Packages.sqlalchemy ];

```

`home-assistant` is the opposite of Nix: 
https://github.com/home-assistant/home-assistant/issues/11134#issuecomment-351793248

We may need to find a way to include additional dependencies.
