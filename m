From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos containers: containers/*/var/empty not removable, even by root
Date: Tue, 02 Jul 2019 04:54:31 +0000
Message-ID: <63028.c507517718@nixpkgs.nixlore.dev>
In-Reply-To: <63028@nixpkgs.nixlore.dev>
References: <63028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63028#issuecomment-507517718
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>but maybe nixos-container destroy don't work in this case?

it does not work. it just does nothing, even when executed a second time.

It should at least print a message if the container data was deleted and if not, why!

It should support deleting data of removed declarative containers.

## Workaround

```
# delete all nixos container data
for i in $(echo /var/lib/containers/*); do chattr -i $i/var/empty ; done
rm -rf /var/lib/containers/
```
