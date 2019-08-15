From: "jarjee" <jarjee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mongodb: 3.4.10 -> 4.0.12
Date: Thu, 15 Aug 2019 00:21:30 +0000
Message-ID: <40082.rc314136084@nixpkgs.nixlore.dev>
In-Reply-To: <40082.rc313978569@nixpkgs.nixlore.dev>
References: <40082@nixpkgs.nixlore.dev> <40082.rc313978569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40082#discussion_r314136084
X-GitHub-Login: jarjee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -97,9 +105,10 @@ in stdenv.mkDerivation rec {
>    meta = {
>      description = "A scalable, high-performance, open source NoSQL database";
>      homepage = http://www.mongodb.org;
> -    license = licenses.agpl3;
> +    license = licenses.sspl;

Good question, according to the [MongoDB README](https://github.com/mongodb/mongo/blob/b73a7d6ab9d38382a6c2f1fd0b5c8369d54d8b95/README#L89):

```
LICENSE

  MongoDB is free and the source is available. Versions released prior to
  October 16, 2018 are published under the AGPL. All versions released after
  October 16, 2018, including patch fixes for prior versions, are published
  under the Server Side Public License (SSPL) v1. See individual files for
  details.
```

Versions [3.4.22](https://docs.mongodb.com/manual/release-notes/3.4/#aug-6-2019), [3.6.13](https://docs.mongodb.com/manual/release-notes/3.6/#jun-10-2019) and [4.0.11](https://docs.mongodb.com/manual/release-notes/4.0/#jul-26-2019) were all released after October 16, 2018; so they all have to be marked as SSPL.
