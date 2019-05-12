From: "asheshambasta" <asheshambasta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: light is not working withough root
Date: Sun, 12 May 2019 10:18:32 +0000
Message-ID: <48623.c491582853@nixpkgs.nixlore.dev>
In-Reply-To: <48623@nixpkgs.nixlore.dev>
References: <48623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48623#issuecomment-491582853
X-GitHub-Login: asheshambasta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding myself to the video group doesn't seem to do the trick. 

Here's the user data:
```
# Create the video group (I've added this line after just adding the user to the video group)
users.groups.video = {}; 

users.users.ashesh = { 
  isNormalUser = true;
  extraGroups = [ "wheel" "video" ]; 
}
```

~Doing `light -U 10` has no effect whatsoever, and just a blank-line is output to stdout.~

---

Scratch that, I was doing something silly.
