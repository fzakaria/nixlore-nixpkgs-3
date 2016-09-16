From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could `services.xserver.xkboptions` be a list not a string?
Date: Fri, 16 Sep 2016 01:29:05 +0000
Message-ID: <18646.c247497994@nixpkgs.nixlore.dev>
In-Reply-To: <18646@nixpkgs.nixlore.dev>
References: <18646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18646#issuecomment-247497994
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are also options to go even further...

```
"grp:caps_toggle, grp_led:scroll"

[
  "grp:caps_toggle"
  "grp_led:scroll"
]

[
  [ "grp" "caps_toggle" ]
  [ "grp_led" "scroll" ]
]

[
  { 
    symbol = "grp";
    key = "caps_toggle";
  }
  {
    symbol = "grp_led";
    key = "scroll";
  }
]
```
