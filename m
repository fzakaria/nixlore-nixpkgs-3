From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage: schema upgrade
Date: Mon, 19 Apr 2021 11:22:11 +0000
Message-ID: <75275.c822391505@nixpkgs.nixlore.dev>
In-Reply-To: <75275@nixpkgs.nixlore.dev>
References: <75275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75275#issuecomment-822391505
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While GCR isn't giving us any 500 errors anymore it seems that the images are either broken or that kubernetes doesn't support them anymore as our k8s services are failing with `ErrImagePull`:
```
Failed to pull image "eu.gcr.io/[project]/[image]:[tag]":  rpc error: code = Unknown desc = failed to pull and unpack image  "eu.gcr.io/[project]/[image]:[tag]": failed to unmarshal  image from schema 1 history: json: cannot unmarshal string into Go  struct field ImageConfig.config.Entrypoint of type []string 
```
