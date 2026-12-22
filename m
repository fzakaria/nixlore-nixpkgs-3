From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomacs: 3.23.3 -> 3.23.5
Date: Tue, 22 Dec 2026 21:04:06 +0000
Message-ID: <584794.c7967622630@nixpkgs.nixlore.dev>
In-Reply-To: <584794@nixpkgs.nixlore.dev>
References: <584794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584794#issuecomment-7967622630
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to crash nomacs by using the 'composite image' plugin and trying to composite the same image over an existing image:
```
[INFO] [Loader::qt] image_filename.png "image/png" QImage::Format_ARGB32 "sRGB_(Unspecified)" transform:none 73ms
terminate called after throwing an instance of 'cv::Exception'
  what():  OpenCV(4.13.0) /build/source/modules/imgproc/src/color.simd_helpers.hpp:92: error: (-15:Bad number of channels) in function 'cv::impl::{anonymous}::CvtHelper<VScn, VDcn, VDepth, sizePolicy>::CvtHelper(cv::InputArray, cv::OutputArray, int) [with VScn = cv::impl::{anonymous}::Set<3, 4>; VDcn = cv::impl::{anonymous}::Set<1>; VDepth = cv::impl::{anonymous}::Set<0, 2, 5>; cv::impl::{anonymous}::SizePolicy sizePolicy = cv::impl::<unnamed>::NONE; cv::InputArray = const cv::_InputArray&; cv::OutputArray = const cv::_OutputArray&]'
> Invalid number of channels in input image:
>     'VScn::contains(scn)'
> where
>     'scn' is 1

Aborted                    (core dumped) results/nomacs-x86_64-linux/bin/nomacs
```
But otherwise seems to work ok. So approval from my side. Basic functionality seems ok.
