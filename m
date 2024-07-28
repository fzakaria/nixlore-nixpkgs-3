From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GSettings schema of installed software not available to gsettings program or dconf-editor
Date: Sun, 28 Jul 2024 19:29:15 +0000
Message-ID: <33277.c2254620501@nixpkgs.nixlore.dev>
In-Reply-To: <33277@nixpkgs.nixlore.dev>
References: <33277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33277#issuecomment-2254620501
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm having the same issue with Nemo file manager. The missing schema causes it to be unable to disable desktop icons, which is needed to remove the "Desktop" entry from the sidebar. See here for more info: https://discourse.nixos.org/t/how-to-remove-desktop-from-the-nemo-sidebar/46571
> 
> Is there a workaround to this? Please explain like I'm 5. Thank you.

Programs look at the XDG_DATA_DIRS env var to figure out where to look for schemas, and thus which ones are installed, so you could try this:

```
environment.sessionVariables = {
   XDG_DATA_DIRS = [ "{pkgs.nemo}/share/gsettings-schemas/nemo-something" ];
}
```

Nemo package and path might be wrong, you'll have to check
