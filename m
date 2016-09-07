From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] texlive: 2015 -> 2016
Date: Wed, 07 Sep 2016 15:41:33 +0000
Message-ID: <16391.c245322685@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-245322685
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: I'm sorry, I purged the hashes in this PR in the meantime (perhaps a mistake to push it here). It should work on the previous refs, e.g. 3be36a5:

```
$ env AWS_ACCESS_KEY_ID=foo AWS_SECRET_ACCESS_KEY=bar maintainers/scripts/copy-tarballs.pl --dry-run --expr '(import ./. {}).texlive'
evaluation returned 7226 tarballs
Net::Amazon::S3: Amazon responded with 403 Forbidden
```
