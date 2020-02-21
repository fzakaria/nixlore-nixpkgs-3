From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] undervolt: init at 0.2.8
Date: Fri, 21 Feb 2020 10:23:56 +0000
Message-ID: <44919.c589592839@nixpkgs.nixlore.dev>
In-Reply-To: <44919@nixpkgs.nixlore.dev>
References: <44919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44919#issuecomment-589592839
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I experimented around a bit with this and found that the first declaration can be condensed down into 

```Nix
  systemd.services.undervolt.wantedBy = [ "post-resume.target" "multi-user.target" ];
  systemd.services.undervolt.after = [ "post-resume.target" ];
```

What exactly does the second one do? I'm not too familiar with udev but it looks like it's supposed to deal with power supply changes?  
I couldn't get the undervolt to go away when (dis-)connecting the charger though.
