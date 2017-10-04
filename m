From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add deja-dup
Date: Wed, 04 Oct 2017 13:08:42 +0000
Message-ID: <29955.c334149331@nixpkgs.nixlore.dev>
In-Reply-To: <29955@nixpkgs.nixlore.dev>
References: <29955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29955#issuecomment-334149331
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it does not look like it is required. After I removed it, there is another error:

    BackendException: Could not initialize backend: No module named gi.repository

Looks like duplicity is not wrapped correctly. Maybe the [wrapper](https://git.launchpad.net/deja-dup/tree/libdeja/tools/duplicity/duplicity) is stripping `PYTHONPATH` or something.
