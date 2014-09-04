From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Small changes to the logic how stdenvLinux handles the gcc wrapper
Date: Thu, 04 Sep 2014 14:32:09 +0000
Message-ID: <3833.c54485527@nixpkgs.nixlore.dev>
In-Reply-To: <3833@nixpkgs.nixlore.dev>
References: <3833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3833#issuecomment-54485527
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: here are the new commits.  The refactoring and the perl doesn't changes the hashes, only the last (which enables testing for coreutils).

The perl has your good idea of enforcing stdenv ? glibc if enableThreading is true.  Please note, that on platforms where stdenv?glibc was false so far this may break, and they have to add enableThreading = false when they invoke perl.  But this is the change that we wanted to have, so we will know explicitly if a perl is threaded on a platform or not.

Since this may break perls in some corner cases, I vote for only pushing this to staging when the staging -> master this week already happened.  If I get no objections before tomorrow, then I will push these changes to staging once the mentioned merge is done.  This change has been discussed enough, I think.
