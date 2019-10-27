From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix handling of lists in whitelistedLicenses and blacklistedLicenses
Date: Sun, 27 Oct 2019 15:27:45 +0000
Message-ID: <72070.c546704946@nixpkgs.nixlore.dev>
In-Reply-To: <72070@nixpkgs.nixlore.dev>
References: <72070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72070#issuecomment-546704946
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this change could break existing configurations: for example if a user has blacklisted a license but some packages they use have a list of licenses, some packages may be silently getting through.  This is probably a good breakage.  If they are using whitelisting and have an unfree package with a list of licenses, they have probably already noticed that whitelisting doesn't work and have done something else (e.g. used `allowUnfreePredicate`).
