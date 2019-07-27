From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: 241.0.0 -> 255.0.0
Date: Sat, 27 Jul 2019 08:55:09 +0000
Message-ID: <65417.c515668197@nixpkgs.nixlore.dev>
In-Reply-To: <65417@nixpkgs.nixlore.dev>
References: <65417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65417#issuecomment-515668197
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with the package and am only using it for google cloud run.

I think the `installPhase` still makes sense but probably wouldn't know if it didn't. 

- There haven't been any changes to `install.sh` or the scripts in the `bin` folder between the two versions.
- The flags `component_manger.disable_update_check` and  `disable_updater` are still present.

I checked that executing the `help` commands for all the wrapped programs (`gcloud bq gsutil git-credential-gcloud.sh docker-credential-gcloud`) as well as `gcloud alpha` and `gcloud beta` (for which there are custom `__init__.py`) still works on `NixOS` and `darwin`.

Let me know if there's anything else I should test or look at.
