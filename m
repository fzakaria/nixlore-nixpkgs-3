From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jupyter: init service
Date: Mon, 02 Apr 2018 07:05:59 +0000
Message-ID: <33673.c377871040@nixpkgs.nixlore.dev>
In-Reply-To: <33673@nixpkgs.nixlore.dev>
References: <33673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33673#issuecomment-377871040
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added myself in the jupyter group yet I could not read /var/lib/jupyter as it belonged to root (I can't remember if this is my fault or a nix problem when creating home).
Also I believe there might be a need to wrap jupyter as
```
nix-shell -p python3Packages.qtconsole
jupyter qtconsole --existing <json>

```
won't work http://jupyter-notebook.readthedocs.io/en/stable/examples/Notebook/Connecting%20with%20the%20Qt%20Console.html
I have to chown/chmod /var/lib/jupyter and use the fullpath to the running instance
jupyter qtconsole --existing /var/lib/jupyter/.local/share/jupyter/runtime/kernel-e881c4f5-8115-406d-838a-888907eeb5b4.json
