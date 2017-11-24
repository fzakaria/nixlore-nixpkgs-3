From: "kquick" <kquick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thespian: Python library init at 3.8.3
Date: Fri, 24 Nov 2017 02:27:59 +0000
Message-ID: <31923.c346727091@nixpkgs.nixlore.dev>
In-Reply-To: <31923@nixpkgs.nixlore.dev>
References: <31923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31923#issuecomment-346727091
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh the thespian tests are oriented toward functional testing to verify that the process management and network communications provided by the package are working correctly.  During the testing it will create hundreds of processes and use a large number of network ports and corresponding resources.  The testing typically takes on the order of 25 minutes to complete.   They certainly could be enabled, but it was my thought that this would be either a bad user experience or a high burden on the hydra system already under stress.  The comment in question was not intended to absolve of the need for general testing, but rather intended to reassure the viewer that there *was* testing performed even though it wasn't performed immediately upon installation.

Do you have a recommendation for a better approach or better wording?
