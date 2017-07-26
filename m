From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenCV contrib python build fails
Date: Wed, 26 Jul 2017 23:37:27 +0000
Message-ID: <26304.c318213813@nixpkgs.nixlore.dev>
In-Reply-To: <26304@nixpkgs.nixlore.dev>
References: <26304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26304#issuecomment-318213813
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I'm running into at the debugger is that for the line:

```python
self.code_include.write( '#include "{0}"\n'.format(hdr[hdr.rindex('opencv2/'):]) )
```

it has a bunch of values of `hdr` which don't contain `opencv2/` anywhere:

```
/run/user/1000/opencv_contrib/dnn/misc/tensorflow/attr_value.pb.cc
/run/user/1000/opencv_contrib/dnn/misc/tensorflow/function.pb.cc
/run/user/1000/opencv_contrib/dnn/misc/tensorflow/graph.pb.cc
/run/user/1000/opencv_contrib/dnn/misc/tensorflow/op_def.pb.cc
/run/user/1000/opencv_contrib/dnn/misc/tensorflow/tensor.pb.cc
/run/user/1000/opencv_contrib/dnn/misc/tensorflow/tensor_shape.pb.cc
/run/user/1000/opencv_contrib/dnn/misc/tensorflow/types.pb.cc
/run/user/1000/opencv_contrib/dnn/misc/tensorflow/versions.pb.cc
/run/user/1000/opencv_contrib/dnn/misc/caffe/caffe.pb.cc
/run/user/1000/opencv_contrib/dnn/misc/tensorflow/attr_value.pb.h
/run/user/1000/opencv_contrib/dnn/misc/tensorflow/function.pb.h
/run/user/1000/opencv_contrib/dnn/misc/tensorflow/graph.pb.h
/run/user/1000/opencv_contrib/dnn/misc/tensorflow/op_def.pb.h
/run/user/1000/opencv_contrib/dnn/misc/tensorflow/tensor.pb.h
/run/user/1000/opencv_contrib/dnn/misc/tensorflow/tensor_shape.pb.h
/run/user/1000/opencv_contrib/dnn/misc/tensorflow/types.pb.h
/run/user/1000/opencv_contrib/dnn/misc/tensorflow/versions.pb.h
/run/user/1000/opencv_contrib/dnn/misc/caffe/caffe.pb.h
```
Almost every other path does, but this makes me wonder how this build ever works on any other system. Does it coincidentally find some `opencv2/` in the path there or something?
