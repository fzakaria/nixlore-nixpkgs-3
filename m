From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfire: init at 0.3.1
Date: Thu, 23 Jan 2020 20:50:00 +0000
Message-ID: <76759.c577870389@nixpkgs.nixlore.dev>
In-Reply-To: <76759@nixpkgs.nixlore.dev>
References: <76759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76759#issuecomment-577870389
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Thra11 in that case you could also do one of the following two things if you want:
1) Patch [meson.build](https://github.com/WayfireWM/wayfire/blob/d6b7df554ecbf35965dd927ad5bda8ed8ff6210f/meson.build#L32) to allow e.g. wlroots <0.11.0 (should most likely be fine with 0.10.x if it doesn't use the RDP backend, which is the only major/breaking change - if it still compiles it should be fine)
2) Override wlroots to use 0.9.1 instead of 0.10.0

I also hope that I didn't unnecessarily delay this PR with my first comment, this was only intended as a suggestion (i.e. open for discussion) and I wasn't sure if this PR was still active (+ I though the final release would be one week earlier).

(**Edit:** And of course I'm happy to help if you need help with the wlroots part.)
