From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libratbag: init at v0.9.903
Date: Tue, 18 Sep 2018 07:26:03 +0000
Message-ID: <46274.c422284243@nixpkgs.nixlore.dev>
In-Reply-To: <46274@nixpkgs.nixlore.dev>
References: <46274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46274#issuecomment-422284243
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking at packaging piper and got stuck on something. The piper application is a python script that includes a import like "import piper.application" in itself. Since meson propagates the python from the nativebuildinputs into this piper script, the python env it runs in does not include the piper package.
Do I need to make a python module in nix for piper, and then include a python with piper in the buildinputs and patch the script after build to use that? I am a bit lost here :(
