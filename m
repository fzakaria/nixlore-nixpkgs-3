From: "AmandaCameron" <AmandaCameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Include the "cue" option to the pam_u2f.so invocation.
Date: Sat, 01 Sep 2018 20:43:22 +0000
Message-ID: <45905.c417885810@nixpkgs.nixlore.dev>
In-Reply-To: <45905@nixpkgs.nixlore.dev>
References: <45905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45905#issuecomment-417885810
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've configured `sudo` to verify my action with my u2f token, however occasionally  I'll forget that I did that, or hit the token too soon before it's being requested, and thus the sudo command just hangs there for a while, eventually just timing out. 

By default the pam_u2f.so module doesn't output any message, or show any prompt at all. The `cue` argument passed to it makes it show a prompt in the console, or in the gdm / polkit authorisiation dialogs (though neither of those cases actually work atm due to #21860 seeming to have fallen through the cracks)
