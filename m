From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostname error check for fetch-ec2 job
Date: Tue, 02 Jun 2015 16:02:10 +0000
Message-ID: <8126.c108001051@nixpkgs.nixlore.dev>
In-Reply-To: <8126@nixpkgs.nixlore.dev>
References: <8126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8126#issuecomment-108001051
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue I ran into was that if you had a very long domain-name (potentially misconfigured due to another admin thinking it is a search domain list) in the dhcp option set, it would fail and the instance wouldn't properly initialize.  It's not common, but not being able to log in to debug caused pain.
