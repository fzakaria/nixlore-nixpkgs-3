From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dockerTools: add docs to docker build functions
Date: Mon, 03 Oct 2016 20:14:25 +0000
Message-ID: <19024.c251213503@nixpkgs.nixlore.dev>
In-Reply-To: <19024@nixpkgs.nixlore.dev>
References: <19024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19024#issuecomment-251213503
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I was getting some permission denied errors because folders have the potential to overwrite each other during the copy contents phase; I switched to using `rsync` instead which seems like a good upgrade over `cp` anyway. As to the `pullImage` function, it seems to be broken; either the API has changed or we're using it wrong. Oh well :(
