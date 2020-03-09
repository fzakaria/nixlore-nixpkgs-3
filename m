From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: init at 1.3.5
Date: Mon, 09 Mar 2020 00:18:53 +0000
Message-ID: <82082.c596270765@nixpkgs.nixlore.dev>
In-Reply-To: <82082@nixpkgs.nixlore.dev>
References: <82082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82082#issuecomment-596270765
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The specific versions of cudnn and cudatoolkit is because they have to match, CUDA performance is actually quite bad reportedly for 9.2 and KataGo, so I selected 10.0, which is the version that the author mentioned he was originally running when he wrote this program.  This program also is tested as working on cuda 10.2, but it requires using [a version of cudnn that has not been accepted into the nixpkgs repository yet.](https://github.com/NixOS/nixpkgs/pull/81843)
