From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 19.09 Keras 2.2.4 is not compatible with Tensorflow 1.14 due to multi-gpu
Date: Mon, 04 Nov 2019 21:58:24 +0000
Message-ID: <72799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72799
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

On 19.09, the packaged versions for Keras and Tensorflow are: 2.2.4 and 1.14.

This results in a bug:

```py
import tensorflow as tf
import numpy as np
from keras.applications.resnet50 import ResNet50
from keras.utils import multi_gpu_model

num_samples = 1000
height = 224
width = 224
num_classes = 10

model = ResNet50(
    weights=None,
    input_shape=(height, width, 3),
    classes=num_classes)

gpus = tf.config.experimental.list_physical_devices('GPU')
print(gpus)
parallel_model = multi_gpu_model(model, gpus=2)
```

Which results in an error: 
`AttributeError: '_TfDeviceCaptureOp' object has no attribute '_set_device_from_string'`

This error has been reported upstream:

* https://github.com/tensorflow/tensorflow/issues/30728
* https://github.com/keras-team/keras/issues/13057

The only tensorflow version that works with 2.2.5 and 2.2.4 is tensorflow 1.13.

So we can rollback to tensorflow 1.13, or backport Keras 2.3.0 to 19.09.

**To Reproduce**

Steps to reproduce the behavior:

1. Checkout the latest 19.09 branch commit
2. Use tensorflow and keras together

**Expected behavior**

No attribute error.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72799
