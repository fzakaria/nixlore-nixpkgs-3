From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Sun, 29 Mar 2020 02:15:59 +0000
Message-ID: <61253.c605547443@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#issuecomment-605547443
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With help from @deliciouslytyped, I tracked down the hang to a call to `np.dot`. It appears to be a multiprocessing related issue. I hoped that bumping sklearn might help but alas same problem. See here for more info: 
https://github.com/AlexEMG/DeepLabCut/issues/637#issuecomment-605538672

Also, indeed @deliciouslytyped’s detective work above is correct. I already had an opencv3 overlay with enableFFMPEG hence hadn’t seen the error. Also fixed this is the push
