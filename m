From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Sat, 28 Mar 2020 13:15:40 +0000
Message-ID: <61253.c605446102@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#issuecomment-605446102
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I looked at it with pudb (which is a pretty nice pdb frontend actually), and I'm getting a failure with 
```
VIDIOC_REQBUFS: Inappropriate ioctl for device
```
at https://github.com/AlexEMG/DeepLabCut/blob/bcef8c961ed27a5fc8f947ef97b29a466e3f371a/deeplabcut/create_project/new.py#L156 , so it's returning an empty video_sets in the next lines - which leads to unset fields in the generated config file for the test.

Seemingly relevant opencv issue https://github.com/opencv/opencv/issues/14721 , and some debug output with `OPENCV_LOG_LEVEL=debug OPENCV_VIDEOIO_DEBUG=1` set:
```
Imported DLC!
CREATING PROJECT
Created "/run/user/1000/tmp.k2PBGUoiP6/source/examples/TEST-Alex-2020-03-28/videos"
Created "/run/user/1000/tmp.k2PBGUoiP6/source/examples/TEST-Alex-2020-03-28/labeled-data"
Created "/run/user/1000/tmp.k2PBGUoiP6/source/examples/TEST-Alex-2020-03-28/training-datasets"
Created "/run/user/1000/tmp.k2PBGUoiP6/source/examples/TEST-Alex-2020-03-28/dlc-models"
Copying the videos
/run/user/1000/tmp.k2PBGUoiP6/source/examples/TEST-Alex-2020-03-28/videos/reachingvideo1.avi
[ INFO:0] VIDEOIO: Enabled backends(3, sorted by priority): V4L2(1000); CV_IMAGES(990); CV_MJPEG(980)
[ WARN:0] VIDEOIO(cvCreateCameraCapture_V4L(filename.c_str())): trying ...

VIDIOC_REQBUFS: Inappropriate ioctl for device
[ WARN:0] VIDEOIO(cvCreateCameraCapture_V4L(filename.c_str())): result=(nil) ...

[ WARN:0] VIDEOIO(cvCreateFileCapture_Images(filename.c_str())): trying ...

[ INFO:0] Pattern: /run/user/1000/tmp.k2PBGUoiP6/source/examples/TEST-Alex-2020-03-28/videos/reachingvideo%01d.avi @ 1
[ INFO:0] CAP_IMAGES: Stop scanning. Can't read image file: /run/user/1000/tmp.k2PBGUoiP6/source/examples/TEST-Alex-2020-03-28/videos/reachingvideo1.avi
[ WARN:0] VIDEOIO(cvCreateFileCapture_Images(filename.c_str())): result=(nil) ...

[ WARN:0] VIDEOIO(createMotionJpegCapture(filename)): trying ...

[ WARN:0] VIDEOIO(createMotionJpegCapture(filename)): result=(nil) isOpened=-1 ...
```

The OpenCV message is from https://github.com/opencv/opencv/blob/95a07ca11c45adc5022bbd098586e2b6f076e82c/modules/videoio/src/cap_images.cpp#L313 , but anyway the commenters on other issues seem to say it's usually a "FFMPEG not compiled in" problem or something like that.
