From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Laptop overheating caused by gnome tracker
Date: Thu, 02 Jun 2016 13:04:36 +0000
Message-ID: <15921.c223284926@nixpkgs.nixlore.dev>
In-Reply-To: <15921@nixpkgs.nixlore.dev>
References: <15921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15921#issuecomment-223284926
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dvc94ch it's long to explain, it's the way nixos and nixos gnome packaging work that make it complicated... yet gnome contributes to make it hard too.

Enter this shell and run your gsettings commands:

```
nix-shell -p gnome3.tracker glib --command 'export XDG_DATA_DIRS=$XDG_DATA_DIRS:$GSETTINGS_SCHEMAS_PATH; return'
```
