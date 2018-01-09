From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] opencv: 3.3.1 -> 3.4.0
Date: Tue, 09 Jan 2018 01:43:14 +0000
Message-ID: <33225.r87394091@nixpkgs.nixlore.dev>
In-Reply-To: <33225@nixpkgs.nixlore.dev>
References: <33225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33225#pullrequestreview-87394091
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It's not ready yet because it breaks `digikam`:
```
[ 68%] Linking CXX shared library libdigikamgui.so                                                                                               
../libs/facesengine/CMakeFiles/digikamfacesenginedatabase_src.dir/recognition-opencv-lbph/opencvlbphfacerecognizer.cpp.o: In function `Digikam::O
penCVLBPHFaceRecognizer::recognize(cv::Mat const&)':                                                                                             
opencvlbphfacerecognizer.cpp:(.text+0x181): undefined reference to `cv::face::FaceRecognizer::predict(cv::_InputArray const&, int&, double&) cons
t'                                                                                                                                               
../libs/facesengine/CMakeFiles/digikamfacesenginedatabase_src.dir/recognition-opencv-lbph/facerec_borrowed.cpp.o: In function `Digikam::LBPHFaceR
ecognizer::create(int, int, int, int, double, Digikam::LBPHFaceRecognizer::PredictionStatistics)':                                               
facerec_borrowed.cpp:(.text+0x6399): undefined reference to `vtable for cv::face::FaceRecognizer'                                                
facerec_borrowed.cpp:(.text+0x6551): undefined reference to `vtable for cv::face::FaceRecognizer'                                                
```
