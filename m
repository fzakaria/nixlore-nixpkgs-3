From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks: patch sw_vers and gcc
Date: Tue, 12 Feb 2019 02:41:53 +0000
Message-ID: <55580.c462591392@nixpkgs.nixlore.dev>
In-Reply-To: <55580@nixpkgs.nixlore.dev>
References: <55580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55580#issuecomment-462591392
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 thanks for troubleshooting this, testing via ofborg is not very productive and I was really troubled by the message saying the folder doesn't exist while it existed on linux. 
@7c6f434c Thanks for following up on the aftermath of my changes. I am sorry for the trouble but considering the amount of changes, I guess it's unavoidable but hopefully the future is brigther.

As for the changes themselves, when I looked in nixpkgs, some packages patch the path to sw_vers while others replace it with 10.10. Why did you choose the latter ?
Removing unzip from PATH means that luarocks won't be able to install src.rock (=zip files) so this should break the install of src.rock packages. I will fix it but what would you suggest @7c6f434c ? Should I just add unzip to the buildInputs ? I didn't want to increase the closure size too much but now that it has become necessary this is justified right ?
