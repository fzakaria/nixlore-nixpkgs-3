From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swapDevices.*.encrypted doesn't work
Date: Sat, 10 Aug 2019 10:46:41 +0000
Message-ID: <66406.c520139013@nixpkgs.nixlore.dev>
In-Reply-To: <66406@nixpkgs.nixlore.dev>
References: <66406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66406#issuecomment-520139013
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, suspend to disk was what I was aiming for! There was a [stackexchange](https://unix.stackexchange.com/questions/529047/is-there-a-way-to-have-hibernate-and-encrypted-swap-on-nixos) answer which said it could/ should be done with a separate partition and I think this was also the idea behind the options given by `swapDevices.*.encrypted` because you can define a keyfile and a blkDevice so it makes sence to be able to have them separate. I do think suspend to disk will work this way. 

To tell the truth I find the current `swapDevices.*.encrypted` not very useful / quite misleading with its options. It would be great if the script for swapon could be altered to be able to do that.
