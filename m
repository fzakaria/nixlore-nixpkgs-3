From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcloud-sdk missing path of /usr/lib/google-cloud-sdk/bin/gcloud
Date: Thu, 02 Jan 2020 01:03:53 +0000
Message-ID: <76737.c570098703@nixpkgs.nixlore.dev>
In-Reply-To: <76737@nixpkgs.nixlore.dev>
References: <76737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76737#issuecomment-570098703
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chrissound I did already stumble into this and fixed it in https://github.com/NixOS/nixpkgs/pull/63037.

We don't want to hardcode to a nix store path in config files, as this path might get garbage collected - see https://github.com/NixOS/nixpkgs/pull/63037/files for an explanation.

This should be part of 19.09, and if `gcloud` is in path, it should discover it automatically. Can you verify?
