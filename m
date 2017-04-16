From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Difficulties installing kdeApps_latest or kdeApps_stable
Date: Sun, 16 Apr 2017 07:18:43 +0000
Message-ID: <6899.c294337833@nixpkgs.nixlore.dev>
In-Reply-To: <6899@nixpkgs.nixlore.dev>
References: <6899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6899#issuecomment-294337833
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johnramsden the applications are actually available as a set, `kdeApplications`. But, as @ttuegel mentioned it is not supported so who knows how long that set will remain available. Because this set currently exists you could append the values with `environment.systemPackages = [ ... ] ++ lib.attrsets pkgs.kdeApplications;`
