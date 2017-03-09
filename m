From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stripDirs: Silence annoying 'File format not recognized' errors
Date: Thu, 09 Mar 2017 10:40:53 +0000
Message-ID: <23648.c285317253@nixpkgs.nixlore.dev>
In-Reply-To: <23648@nixpkgs.nixlore.dev>
References: <23648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23648#issuecomment-285317253
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy, @Mic92 : I am a bit annoyed about this PR. There has been work pending on this for some time, where the biggest difficulty was that it was not recommended to silence errors.
This just ignores errors from strip. I know that strip has inconsistent return values, but `strip ... 2>/dev/null || true` is too radical in a build. We need to detect OOM errors and such, which is done by parsing error messages, not ignoring them.
Please see  #15087 and it's follow-up #15339.
