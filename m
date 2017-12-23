From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmTools can't build CentOS RPMs of current Nix for want of sufficiently recent GCC
Date: Sat, 23 Dec 2017 09:07:22 +0000
Message-ID: <32900.c353715451@nixpkgs.nixlore.dev>
In-Reply-To: <32900@nixpkgs.nixlore.dev>
References: <32900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32900#issuecomment-353715451
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# Build against the SCL in /opt/<provider>/
$ rpmbuild -ba package.spec --define 'scl <name>'
```
So instead of sourcing the `scl` we add it here to build a proper `scl` RPM. And, for during runtime, we need to invoke the daemon through the `scl`, see 2.4.3 at https://access.redhat.com/documentation/en-us/red_hat_software_collections/1/html/1.0_release_notes/chap-installation_and_usage#sect-Installation_and_Usage-Use
```
service software_collection-service_name start
```
