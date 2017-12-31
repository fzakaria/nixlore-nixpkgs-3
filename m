From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmTools: support specifying multiple repositories
Date: Sun, 31 Dec 2017 21:18:02 +0000
Message-ID: <32320.c354624186@nixpkgs.nixlore.dev>
In-Reply-To: <32320@nixpkgs.nixlore.dev>
References: <32320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32320#issuecomment-354624186
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc from the devtoolset-7 is 7.2.1 and can be used on CentOS 7.4:

https://www.softwarecollections.org/en/scls/rhscl/devtoolset-7/

Which I think could be grabbed using something like:

http://mirror.centos.org/centos/7/sclo/x86_64/rh/repodata/4fa6a0369ce6428286d2f663789abaf1c9bb44abbee8a12da7593e64335da666-primary.xml.gz

Two notes, though:

* Will need to wrap in 'scl enable devtoolset-7 bash` or adjust PATH to include devtools paths (/opt/something/...)
* Looking at [listing in that directory](http://mirror.centos.org/centos/7/sclo/x86_64/rh/repodata/?C=M;O=D) it looks like these only live for a few months, maybe? I'm not sure of all the details but this might require periodic maintenance or impact long-term reproducibility.

EDIT: Whoops looks like all of this is mentioned over on https://github.com/NixOS/nixpkgs/issues/32900#issue-283604597 !
