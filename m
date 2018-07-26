From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maven builds are not documented in nixpgs manual
Date: Thu, 26 Jul 2018 12:37:35 +0000
Message-ID: <19741.c408082884@nixpkgs.nixlore.dev>
In-Reply-To: <19741@nixpkgs.nixlore.dev>
References: <19741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19741#issuecomment-408082884
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 I'm giving your script a try. I've seen a couple of issues that I'm currently fixing:

* It sometimes produces duplicates in the `repo.nix` file - not sure why they're there, so maybe the script should just check for them
* The `groupId` always started with a `.`, which produced an invalid URL - I've changed it to `groupId=$(echo $(cut -d / -f 2));`

I'll let you know how building K goes.
