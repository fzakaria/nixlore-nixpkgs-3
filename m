From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 68.0.3440.106 -> 69.0.3497.81
Date: Sat, 08 Sep 2018 18:24:00 +0000
Message-ID: <46348.c419663294@nixpkgs.nixlore.dev>
In-Reply-To: <46348@nixpkgs.nixlore.dev>
References: <46348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46348#issuecomment-419663294
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 18.03 this won't build if cherry-picked directly, unless I did something wrong during conflict resolution.
```
  configuring
  ERROR at //ui/events/BUILD.gn:80:12: Assignment had no effect.
    friend = [ ":*" ]
             ^------
  You set the variable "friend" here and it was unused before it went
  out of scope.
  See //BUILD.gn:211:7: which caused the file to be included.
        "//ui/events:events_unittests",
        ^-----------------------------
```
(security fixes means we probably should do it)
