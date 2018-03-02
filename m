From: "roelvandijk" <roelvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: flag to enable tbb
Date: Fri, 02 Mar 2018 13:26:24 +0000
Message-ID: <36170.c369920184@nixpkgs.nixlore.dev>
In-Reply-To: <36170@nixpkgs.nixlore.dev>
References: <36170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36170#issuecomment-369920184
X-GitHub-Login: roelvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I cherry-picked #36170 after #36211. Unfortunately it doesn't work.

```
filter_opencv_tracker.cpp: In function 'void analyze(mlt_filter, cv::Mat, private_data*, int, int, int, int)':
filter_opencv_tracker.cpp:114:33: error: 'create' is not a member of 'cv::Tracker'
    data->tracker = cv::Tracker::create( "KCF" );
                                 ^~~~~~
filter_opencv_tracker.cpp:118:33: error: 'create' is not a member of 'cv::Tracker'
    data->tracker = cv::Tracker::create( data->algo );
                                 ^~~~~~
```

It appears to be fixed in the master of mlt: https://github.com/mltframework/mlt/blob/master/src/modules/opencv/filter_opencv_tracker.cpp#L113
There is an explicit check for OpenCV >= 3.3.
