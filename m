From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gthumb does not play videos
Date: Sun, 14 Oct 2018 19:36:28 +0000
Message-ID: <43551.c429655515@nixpkgs.nixlore.dev>
In-Reply-To: <43551@nixpkgs.nixlore.dev>
References: <43551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43551#issuecomment-429655515
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I haven't asked upstream. (Too little time.)

To test:
1. Download short test video: ```$ youtube-dl https://www.youtube.com/watch?v=C0DPdy98e4c```
2. Check that video plays in totem: ```$ totem "TEST VIDEO-C0DPdy98e4c.mkv"```
3. Check that video plays in gthumb (WILL NOT WORK): ```$ gthumb "TEST VIDEO-C0DPdy98e4c.mkv"```

With the patch from https://github.com/NixOS/nixpkgs/issues/43551#issuecomment-405092213 it should play the audio, but still have no picture. (At least that's what it did on release-18.03 branch in july.)
