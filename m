From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipse: update to 4.4.2
Date: Tue, 21 Apr 2015 16:58:36 +0000
Message-ID: <6648.c94870477@nixpkgs.nixlore.dev>
In-Reply-To: <6648@nixpkgs.nixlore.dev>
References: <6648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6648#issuecomment-94870477
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to install this on 14.12 32 bit, and got a hash error on the .tar.gz.
The odd thing is that neither of the hashes from the error are in the .nix.

nix-env -f /home/bart/source/nixpkgs -iA eclipses.eclipse_sdk_442
replacing old ‘eclipse-sdk-4.2.1’
installing ‘eclipse-sdk-4.4.2’
these derivations will be built:
  /nix/store/xkmds00jgh59qfa18xb2v7fnrykiwvlk-eclipse-SDK-4.4.2-linux-gtk.tar.gz.drv
  /nix/store/f7hhjiacjq2v604l8dvfxsgk6mhd1gpm-eclipse-sdk-4.4.2.drv
building path(s) ‘/nix/store/iqsw0skj41dyq2yykl3626ywyqm6f6hf-eclipse-SDK-4.4.2-linux-gtk.tar.gz’

trying http://download.eclipse.org/eclipse/downloads/drops4/R-4.4.2-201502041700/eclipse-SDK-4.4.2-linux-gtk.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  195M  100  195M    0     0   114k      0  0:29:13  0:29:13 --:--:-- 85336
output path ‘/nix/store/iqsw0skj41dyq2yykl3626ywyqm6f6hf-eclipse-SDK-4.4.2-linux-gtk.tar.gz’ should have sha256 hash ‘0pbkma15wg414x9khnagsyk18z9m8f78kin6pdbilyl8kz73hhlz’, instead has ‘1hacyjjwhhxi7r3xyhpqgjqpd5r0irw9bfkalz5s5l6shb0lq4i7’
cannot build derivation ‘/nix/store/f7hhjiacjq2v604l8dvfxsgk6mhd1gpm-eclipse-sdk-4.4.2.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/f7hhjiacjq2v604l8dvfxsgk6mhd1gpm-eclipse-sdk-4.4.2.drv’ failed
