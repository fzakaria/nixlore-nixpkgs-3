From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munin: refactor package and add nixos service
Date: Sun, 20 Oct 2013 09:53:44 +0000
Message-ID: <1090.c26669919@nixpkgs.nixlore.dev>
In-Reply-To: <1090@nixpkgs.nixlore.dev>
References: <1090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1090#issuecomment-26669919
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric: Thanks! I tested it on my laptop and desktop. It works :-)

A few comments/questions:
- Why do you extract "family" and "capabilities" from the plugins and then append that info back into the plugin? Or did I misunderstand that code? I saw a few "sh: sed: command not found" in the build log. Related?
- I think it is better to wrap the plugins when building the munin package instead of doing it in the nixos module. IMHO, the nixos module should just copy plugins to munin-available-plugins. The way it looks now, munin package is "incomplete" as it depends on nixos module to fix its plugins.
- Your pull includes "add ike: IPSec client". Is that intentional?
