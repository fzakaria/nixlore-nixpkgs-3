From: "sondr3" <sondr3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with "No such file or directory"
Date: Sat, 14 Apr 2018 21:06:38 +0000
Message-ID: <38928.c381360559@nixpkgs.nixlore.dev>
In-Reply-To: <38928@nixpkgs.nixlore.dev>
References: <38928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38928#issuecomment-381360559
X-GitHub-Login: sondr3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you change `boot.loader.efi.canTouchEfiVariables`? I set this to true in my most recent install and it failed with your exact message, but setting it to false actually made it work. Once it had then installed and I rebooted into the machine I could set it back to true again and everything worked fine.
