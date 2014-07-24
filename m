From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use XQuartz on Darwin
Date: Thu, 24 Jul 2014 18:57:41 +0000
Message-ID: <3101.c50062138@nixpkgs.nixlore.dev>
In-Reply-To: <3101@nixpkgs.nixlore.dev>
References: <3101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3101#issuecomment-50062138
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just gave this one last self-review, and I found that there was an error logged in `/var/log/system.log` mentioning that `fc-cache` couldn't find the default font config file. I had to export `FONTCONFIG_FILE` in the script that the privileged daemon invokes. I made that change and fixed a couple copy-paste errors in commit https://github.com/cstrahan/nixpkgs/commit/7c7308dfe567d70895f81559a5bc593b784861ec.
