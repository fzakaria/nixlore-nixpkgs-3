From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Tue, 10 Mar 2020 03:08:02 +0000
Message-ID: <78810.c596878564@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-596878564
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

paperclip seems to think every image is spoofing its mime-type because `file` is broken:

```
Mar 10 03:04:00 mastodon sidekiq[542]: Command :: file -b --mime '/tmp/8d777f385d3dfec8815d20f7496026dc20200310-542-1hamoti'
Mar 10 03:04:00 mastodon sidekiq[542]: [paperclip] Trying to link /tmp/8d777f385d3dfec8815d20f7496026dc20200310-542-1hamoti to /tmp/af89efbec357bd2465f89d42de4bc46420200310-542-127xtnf.png
Mar 10 03:04:00 mastodon sidekiq[542]: Command :: file -b --mime '/tmp/af89efbec357bd2465f89d42de4bc46420200310-542-127xtnf.png'
Mar 10 03:04:00 mastodon sidekiq[542]: [paperclip] Content Type Spoof: Filename 12aca345e22301fd.png ( from Headers, ["image/png"] from Extension), content type discovered from file command: . See documentation to allow this combination.
Mar 10 03:04:00 mastodon sidekiq[542]: [paperclip] Trying to link /tmp/8d777f385d3dfec8815d20f7496026dc20200310-542-1hamoti to /tmp/af89efbec357bd2465f89d42de4bc46420200310-542-pu5ekk.png
Mar 10 03:04:00 mastodon sidekiq[542]: Command :: file -b --mime '/tmp/af89efbec357bd2465f89d42de4bc46420200310-542-pu5ekk.png'
Mar 10 03:04:00 mastodon sidekiq[542]: [paperclip] Content Type Spoof: Filename 12aca345e22301fd.png ( from Headers, ["image/png"] from Extension), content type discovered from file command: . See documentation to allow this combination.
```
