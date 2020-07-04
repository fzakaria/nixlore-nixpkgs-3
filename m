From: "2-bits" <2-bits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains rider: backend on .Net Core support
Date: Sat, 04 Jul 2020 21:41:04 +0000
Message-ID: <86227.c653815614@nixpkgs.nixlore.dev>
In-Reply-To: <86227@nixpkgs.nixlore.dev>
References: <86227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86227#issuecomment-653815614
X-GitHub-Login: 2-bits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mausch 

My platform is NixOS 20.03 and Nix 2.3.6.

So, I got the idea that if it's working for somebody else, it might be something in my local configuration that's causing the problem. I tried nuking basically any directory that looked like it might have some JetBrains stuff in it so `rm -rf .cache/JetBrains/ .java/.userPrefs/jetbrains/ .local/share/JetBrains .config/JetBrains/`. Unfortunately, it didn't fix it for me. 

But then... I tried it *your way*, by which I mean I ran the command your provided ... annnnnd it worked.

So, I'm afraid I might have been muddying the waters here. I'm new to Nix and NixOS, and I was trying to get my preferred dotnet IDE running. The way I tested this pull request was to download this files changed in this pull request (the `default.nix`, and I also nabbed `common.nix`) and added this 

     rider = pkgs.callPackage ~/.nix/pkgs/rider {}; 

to my packageOverrides, where .nix/pkgs/rider was where I stuck the files. I am getting the feeling that this might have not been a comprehensive or accurate way of doing things.
