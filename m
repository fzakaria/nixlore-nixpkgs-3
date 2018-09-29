From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: remove unused vendored Gemfile{,.lock}
Date: Sat, 29 Sep 2018 18:18:08 +0000
Message-ID: <47519.rc221435961@nixpkgs.nixlore.dev>
In-Reply-To: <47519.rc221427220@nixpkgs.nixlore.dev>
References: <47519@nixpkgs.nixlore.dev> <47519.rc221427220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47519#discussion_r221435961
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vagrant/.gitignore b/pkgs/development/tools/vagrant/.gitignore
> @@ -0,0 +1,2 @@
> +/Gemfile
> +/Gemfile.lock

Normally the bundix workflow involves copying the Gemfile and Gemfile.lock into nixpkgs, however vagrant is a bit special. Since we're using empty files for those two, copying them into nixpkgs does nothing, so this was meant to ease the workflow for someone who is used to the standard bundix workflow.

This isn't necessary, but I thought it would be nice to have.
