From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] pythonPackages.stem: unmarked as broken
Date: Fri, 24 Apr 2020 18:11:27 +0000
Message-ID: <85896.r400167349@nixpkgs.nixlore.dev>
In-Reply-To: <85896@nixpkgs.nixlore.dev>
References: <85896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85896#pullrequestreview-400167349
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Should either work on py38 or be disabled on py38.

To work on py38, I suggest adding ``pythonPackages.distro`` to build, and then patching the offending line to use ``distro.linux_distribution()`` 
(e.g. via ``substituteInPlace FILE_NAME --replace "platform.linux_distribution(" "distro.linux_distribution("``)
