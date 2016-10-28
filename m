From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: easier detection of mass rebuilds
Date: Fri, 28 Oct 2016 13:54:10 +0000
Message-ID: <19045.c256925851@nixpkgs.nixlore.dev>
In-Reply-To: <19045@nixpkgs.nixlore.dev>
References: <19045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19045#issuecomment-256925851
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also like it to print the "roots of change", i.e. those derivations in the DAG that have changed their outPath but none of their dependencies did change their outPath. Even in mass rebuilds, such list of "roots" should be typically very small. (EDIT: this might include the dependency graph of a few levels above those points.)
