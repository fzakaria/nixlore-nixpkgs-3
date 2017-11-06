From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chrome-gnome-shell: refactor
Date: Mon, 06 Nov 2017 17:23:01 +0000
Message-ID: <28882.c342221488@nixpkgs.nixlore.dev>
In-Reply-To: <28882@nixpkgs.nixlore.dev>
References: <28882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28882#issuecomment-342221488
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you could get it working in chromium/chrome out of the box by adding this lines into module:
```
  environment.etc."chromium/native-messaging-hosts/org.gnome.chrome_gnome_shell.json".source = "${pkgs.chrome-gnome-shell}/etc/chromium/native-messaging-hosts/org.gnome.chrome_gnome_shell.json";
  environment.etc."opt/chrome/native-messaging-hosts/org.gnome.chrome_gnome_shell.json".source = "${pkgs.chrome-gnome-shell}/etc/opt/chrome/native-messaging-hosts/org.gnome.chrome_gnome_shell.json";
```
