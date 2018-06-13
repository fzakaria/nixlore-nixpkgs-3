From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio requires KVM?
Date: Wed, 13 Jun 2018 07:06:55 +0000
Message-ID: <41703.c396836474@nixpkgs.nixlore.dev>
In-Reply-To: <41703@nixpkgs.nixlore.dev>
References: <41703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41703#issuecomment-396836474
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strace does not follow childs, you are only seeing the output for the wrapper shell script. Try `strace -f` or even better try to start the `avd-manager` from the android-studio console with strace to be not so overwhelmed by the output. There is also an -o parameter to redirect the output to a file.
