From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.{pygobject3,gst-python} collision on 17.09
Date: Wed, 17 Jan 2018 09:52:28 +0000
Message-ID: <33932.c358252959@nixpkgs.nixlore.dev>
In-Reply-To: <33932@nixpkgs.nixlore.dev>
References: <33932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33932#issuecomment-358252959
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The collision appears to be a namespace issue. Typically these only occur on Python 2, because on Python 3 the files would not exist because of PEP 420. In this case, the issue appears to be that the contents of the two files is actually different. Note the issue does not occur on master.
