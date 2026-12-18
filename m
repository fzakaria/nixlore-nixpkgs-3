From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: 2.6.13 -> 2.7.1
Date: Fri, 18 Dec 2026 23:29:37 +0000
Message-ID: <571737.c7856302000@nixpkgs.nixlore.dev>
In-Reply-To: <571737@nixpkgs.nixlore.dev>
References: <571737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571737#issuecomment-7856302000
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> my understanding is that the database format stuff with lmdb may require some manual care, but im not certain what form that takes. im looking at https://www.openldap.org/doc/admin27/appendix-upgrading.html; do we require any module changes?

I came here because I saw a similar note in Fedora's OpenLDAP 2.7 change page and wanted to check how we will handle this in NixOS...

Specifically, quoting the OpenLDAP upgrading appendix doc, the old database must be exported using an *OpenLDAP 2.6 slapcat binary*.

I had a quick look in the git history at how this was handled for previous OpenLDAP mdb version format changes... Commit 39ef6322b5b9dcddaee2a1caf7b07c09747784a2 back in 2022 was the last major bump from 2.4 straight to 2.6 and just came with a release note saying:

> `openldap` (and therefore the slapd LDAP server) were updated to version 2.6.2. The project introduced backwards-incompatible changes, namely the removal of the bdb, hdb, ndb, and shell backends in slapd. Therefore before updating, dump your database `slapcat -n 1` in LDIF format, and reimport it after updating your `services.openldap.settings`, which represents your `cn=config`.

I guess that's a bare minimum we could do here... It would be nicer if we treated this more like Postgres where both the 2.6 and 2.7 packages are available in nixpkgs so that we can run the slapcat from 2.6 and feed it to the slapadd from 2.7 in a single system, perhaps as an automatic migration done in the NixOS module...
