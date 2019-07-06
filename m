From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot import opencv python module
Date: Sat, 06 Jul 2019 15:48:05 +0000
Message-ID: <64363.c508935677@nixpkgs.nixlore.dev>
In-Reply-To: <64363@nixpkgs.nixlore.dev>
References: <64363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64363#issuecomment-508935677
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to have made a poor assumption.  I assumed `cv2` meant literally version 2, instead `cv2` covers every version of CV after a certain point (I had assumed they went from `cv` to `cv2` to `opencv` through releases, but they actually kept `cv2` around for legacy reasons.)

From further research OpenCV2 does not officially support python3, and unofficially it does not even compile as observed by @FRidh 

Should attempting to install this package as a python37Package throw an error?  Or is the current behavior as expected?  What is normative in this case?
