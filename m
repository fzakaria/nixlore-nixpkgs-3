From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 16.03-beta tag isn't picked up by git describe
Date: Thu, 24 Mar 2016 12:56:47 +0000
Message-ID: <13737.c200820366@nixpkgs.nixlore.dev>
In-Reply-To: <13737@nixpkgs.nixlore.dev>
References: <13737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13737#issuecomment-200820366
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another problem with the current tags is that the version number they report is different from the NixOS version. For instance, for NixOS 15.09.1172.8f56c38, doing `git describe` gives:

```
15.09-631-g8f56c38
```

Deleting the `15.09` tag does give the right commit count:

```
15.09-beta-1172-g8f56c38
```

For 16.03, the `16.03-beta` tag gives the wrong result, e.g. for 16.03.280.531baf8:

```
16.03-beta-272-g531baf8
```

I've just fixed that (4be705574a36e4117588fbe8451d35f7a55a96c5).

IMHO we should:
- Get rid of the -beta tags, they're not really useful.
- Make the 16.03 tag point to the first commit on the 16.03 branch. Possibly name it `release-16.03-start`. (I have some tags named `release-13.10-start` and `release-14.04-start` locally, but apparently I never pushed them.)

Alternatively, get rid of all tags since our release process doesn't use them and thus they're only likely to confuse people.
