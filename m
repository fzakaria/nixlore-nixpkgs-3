From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python build support scripts uses bash 4 features, but stdenvNative may lack bash 4
Date: Fri, 06 Jun 2014 19:22:10 +0000
Message-ID: <2835.c45374654@nixpkgs.nixlore.dev>
In-Reply-To: <2835@nixpkgs.nixlore.dev>
References: <2835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2835#issuecomment-45374654
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some experimentation, it's evident that the script is just defining `pythonPathsSeen` as an associative array to make it a glorified set; if I make it an array (without even checking for duplicates) the script executes properly.
